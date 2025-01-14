From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: add dockerHost module option
Date: Tue, 14 Jan 2025 05:09:55 +0000
Message-ID: <371480.rc1914255381@nixpkgs.nixlore.dev>
In-Reply-To: <371480.patch.bc9d80d5c10d@nixpkgs.nixlore.dev>
References: <371480@nixpkgs.nixlore.dev> <371480.patch.bc9d80d5c10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371480#discussion_r1914255381
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -186,6 +186,10 @@ let
>                            ) "dockerImage option is required for ${service.executor} executor (${name})"
>                          );
>                          [ "--docker-image ${service.dockerImage}" ]
> +                        ++ [
> +                          "--docker-host"

Check if service.dockerHost is empty here.
