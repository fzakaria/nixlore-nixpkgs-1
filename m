From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.opensnitch.rules: Missing RFC3339 timestamp
Date: Thu, 19 Jun 2025 05:43:10 +0000
Message-ID: <404113.c2986682570@nixpkgs.nixlore.dev>
In-Reply-To: <404113@nixpkgs.nixlore.dev>
References: <404113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404113#issuecomment-2986682570
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add a `created` field for each of your rules.
Like so:
```diff
    rules = {
      systemd-timesyncd = {
+       created = "2018-04-07T14:13:27.903996051+02:00";
        name = "systemd-timesyncd";
        enabled = true;
        action = "allow";
        duration = "always";
        operator = {
          type = "simple";
          sensitive = false;
          operand = "process.path";
          data = "${lib.getBin pkgs.systemd}/lib/systemd/systemd-timesyncd";
        };
      };
   };
```
