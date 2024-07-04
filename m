From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nireports: init at 23.2.1
Date: Thu, 04 Jul 2024 20:29:29 +0000
Message-ID: <317618.rc1666047943@nixpkgs.nixlore.dev>
In-Reply-To: <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev> <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618#discussion_r1666047943
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  disabledTests = [
> +    # try to download data:
> +    "test_cifti_surfaces_plot"
> +    "test_mriqc_plot_mosaic"
> +    # fails when run under pytest-xdist
> +    "test_reportlets.py"

That won't disable the test, it still being run. I think to disable all tests in a file you have to use `disabledTestPaths` and specify path from repo root.

Another way this problem can be solved, is by forcing pytest-xdist to run things synchronously. Since there aren't that many tests, and they are quick, distribution is not that important. And running more test is a good thing.
I think number of processes is set by this hook:
https://github.com/NixOS/nixpkgs/blob/2d7a6fdc142af32d68d669658199926053b20d57/pkgs/development/python-modules/pytest-xdist/setup-hook.sh#L1C1-L5C2

However, specifying whole file in `disabledTestPaths` is fine.
