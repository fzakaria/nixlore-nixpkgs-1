From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Add ID mapping option to `containers.<name>.bindMounts`
Date: Tue, 03 Dec 2024 08:09:27 +0000
Message-ID: <329530.c2513815925@nixpkgs.nixlore.dev>
In-Reply-To: <329530@nixpkgs.nixlore.dev>
References: <329530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329530#issuecomment-2513815925
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until the proper option, this is a workaround, eg. for `idmap` (useful with `extraFlags = [ "--private-users=pick" ];`):
````nix
containers."service-example".bindMounts."bindmountrun" = {
  mountPoint = "/run/service:idmap";
  hostPath = "/run/service-example";
  isReadOnly = false;
};
```
