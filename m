From: "kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/couchdb: Add support for additional config files
Date: Thu, 13 Nov 2025 19:24:22 +0000
Message-ID: <358006.c3529368691@nixpkgs.nixlore.dev>
In-Reply-To: <358006@nixpkgs.nixlore.dev>
References: <358006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358006#issuecomment-3529368691
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cacfd3a here you go:

```
  services.couchdb = {
    enable = true;
    extraConfigFiles = [ config.age.secrets.app-couchbase-ini.path ];
  };
```
  
```
❯  nix run github:ryantm/agenix -- -i ~/.ssh/id_rsa -d app-couchbase.ini.age
[admins]
admin = MY_SUPER_SECRET_PASSWORD_THAT_I_DONT_WANT_IN_THE_NIX_STORE
```
