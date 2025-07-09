From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.listmonk: user report
Date: Wed, 09 Jul 2025 18:19:45 +0000
Message-ID: <423855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423855
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just set up listmonk on NixOS and wanted to share a bit of a "user report" of the module. In the end I just ended up doing my own thing and not using the module but I did try to use it at first and it inspired my final result. But I figured it would be useful to share feedback for future improvements or in case someone else is hitting the same problems.

I'll probably just immediately close this issue. If there is lots of agreement we can always re-open and use it to track improvements (or just open another more focused issue on specific improvements).

---

The "critical failure" of the module I didn't want to store my SMTP password in the Nix store, and I didn't want to configure everything manually. This is seemingly incompatible with the module. There are two main reasons for this:

1. The only way to configure the SMTP server declaratively is `services.listmonk.database.settings.smtp` which ends up in the Nix store.
2. For declarative settings you need to use `services.listmonk.database.settings` but this forces the setting of `smtp` via the Nix store (it is an evaluation error if not provided).

So basically if you want to use the declarative settings you are *required* to set `smtp` with it that requires putting the password in the Nix store.

You can work around this by inserting your own SQL script and ordering it after the `ExecStartPre` scripts from the module but this seems too fragile and requires reimplementing ``services.listmonk.database.settings` SQL script and value encoding anyways. So for me it just made sense to ditch the module.

This is basically a consequence of the 0.7.0 update which removed the ability to declaratively define most options in either the config file or environment variables. There is https://github.com/knadh/listmonk/issues/212 but it is closed and doesn't seem to be an upstream priority.

Probably the easiest hook would be to to provide an SQL file to set settings. This would be guaranteed to run after the settings defined by this module. That way you can provide a garbage value like `services.listmonk.database.settings.smtp = [];` (or just make sure all pre-defined values have defaults). But for more flexibility arbitrary scripts could be run. I guess for that approach we would basically promise that `ExecStartPre = lib.mkAfter ...` runs after the DB setup (which is already the case today).

Anther option that could be a little more polished is provide some sort of standard transformation from the environment file (or some other file) to the database. For example the user passes in a file (TSV? JSON?) and the module inserts it into the settings table on start. If the format is picked well the user doesn't have to worry about the encoding, database name, table or any of the other clutter that would need to be dealt with when creating a custom script.

---

cc: @RaitoBezarius @MarcelCoding

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423855
