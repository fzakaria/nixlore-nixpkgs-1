From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: add systemd slice
Date: Fri, 27 Sep 2024 19:46:49 +0000
Message-ID: <343523.rc1779082067@nixpkgs.nixlore.dev>
In-Reply-To: <343523.patch.dd7a192b4f20@nixpkgs.nixlore.dev>
References: <343523@nixpkgs.nixlore.dev> <343523.patch.dd7a192b4f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343523#discussion_r1779082067
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1127,6 +1127,11 @@ in {
>  
>      environment.systemPackages = [ gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];
>  
> +    systemd.slices.system-gitlab = {
> +      description = "Common slice for all GitLab services.";

These descriptions are generally short, capitalized names that should not end with a dot. See https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Description=.

Suggestion: "GitLab DevOps Platform Slice".
