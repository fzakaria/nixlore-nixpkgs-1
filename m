From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-db-config service fails, wrong database.yml layout
Date: Wed, 10 Jan 2024 10:19:09 +0000
Message-ID: <280004.c1884564402@nixpkgs.nixlore.dev>
In-Reply-To: <280004@nixpkgs.nixlore.dev>
References: <280004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280004#issuecomment-1884564402
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, `databasePasswordFile` is not used in this instance.

it boils down to:

```nix
services.gitlab = {
    enable = true;
    initialRootPasswordFile = "path/to/file;
    host = "FQND";
    user = "user";
    group = "user";
    databaseUsername = "user";
    databaseName = "name";

     secrets = {
      dbFile = "path/to/file";
      secretFile = "path/to/file";
      otpFile = "path/to/file";
      jwsFile = "path/to/file";
    };
};
```
