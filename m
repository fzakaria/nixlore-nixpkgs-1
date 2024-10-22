From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Add gitlab-rails and gitlab-rake to packages
Date: Tue, 22 Oct 2024 11:56:41 +0000
Message-ID: <350433.c2429080896@nixpkgs.nixlore.dev>
In-Reply-To: <350433@nixpkgs.nixlore.dev>
References: <350433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350433#issuecomment-2429080896
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working by not assigning the defaults value in the options declaration:

```nix
packages.gitlab-rake = mkPackageOption pkgs "gitlab-rake" { };
packages.gitlab-rails = mkPackageOption pkgs "gitlab-rails" { };
```

and doing the assignment in the config block:
```nix
services.gitlab.packages.gitlab-rake = mkDefault gitlab-rake;
services.gitlab.packages.gitlab-rails = mkDefault gitlab-rails;

# systemPackages should probably also be updated:
environment.systemPackages = [ cfg.packages.gitlab-rake cfg.packages.gitlab-rails cfg.packages.gitlab-shell ];
```

I can then use `"${config.services.gitlab.packages.gitlab-rails}/bin/gitlab-rails` to get the nix store path like attended. Not sure how clean is this solution however.
