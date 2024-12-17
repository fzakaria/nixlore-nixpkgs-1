From: "pete-murphy" <pete-murphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Dec 2024 18:53:32 +0000
Message-ID: <341421.c2549335570@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2549335570
X-GitHub-Login: pete-murphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I was able to get the real `pg_config` on my `PATH` by making this change
```diff
  environment.systemPackages = [
-   pkgs.postgresql_14
+   pkgs.postgresql_14.dev
  ];
```
in my (`nix-darwin`) `flake.nix`. 

But if I try to add
```
services.postgresql.enable = true;
```
then `pg_config` again resolves to the fake `pg_config`. I'm not very adept at Nix so maybe the combination of `services.postgresql.enable = true;` and `systemPackages = [ pkgs.postgresql.dev ];` doesn't make sense. In any case, thanks for pointing me in the right direction, I'll try to troubleshoot in another forum.
