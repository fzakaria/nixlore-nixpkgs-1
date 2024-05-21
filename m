From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] chart-releaser: init at v1.6.1
Date: Tue, 21 May 2024 18:40:06 +0000
Message-ID: <313376.rc1608799654@nixpkgs.nixlore.dev>
In-Reply-To: <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev> <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376#discussion_r1608799654
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  # https://github.com/helm/chart-releaser/blob/fa01315c4668d4fca627a5afc67409e31b27305c/.goreleaser.yml#L37
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-X github.com/helm/chart-releaser/v3/ct/cmd.Version=${version}"
> +    "-X github.com/helm/chart-releaser/v3/ct/cmd.GitCommit=${src.rev}"
> +    "-X github.com/helm/chart-releaser/v3/ct/cmd.BuildDate=19700101-00:00:00"

```suggestion
    "-X github.com/helm/chart-releaser/cr/cmd.Version=${version}"
    "-X github.com/helm/chart-releaser/cr/cmd.GitCommit=${src.rev}"
    "-X github.com/helm/chart-releaser/cr/cmd.BuildDate=19700101-00:00:00"
```
