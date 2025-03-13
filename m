From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Thu, 13 Mar 2025 07:53:03 +0000
Message-ID: <388272.rc1992961090@nixpkgs.nixlore.dev>
In-Reply-To: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev> <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#discussion_r1992961090
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -6,40 +6,69 @@
> [...]
>    preBuild = ''
>      mkdir -p build/ui
>      touch build/ui/index.html
> +    export BUILD_DATE=$(date -u +%Y-%m-%dT%H:%M:%SZ)
> +    rm -rf hack/schema
>    '';
>  
>    doCheck = false;

```suggestion
  nativeCheckInputs = [ git ];
```
This fixes the test that executes git. (also add git to the parameters at the top)

The docker test still needs to be disabled

```
--- FAIL: TestPull (0.00s)
    --- FAIL: TestPull/pulling_a_cosign_image_is_successful_and_doesn't_add_anything_to_the_cache (0.42s)
        pull_test.go:152:
                Error Trace:    /build/source/src/internal/packager/images/pull_test.go:152
                Error:          Received unexpected error:
                                Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
                Test:           TestPull/pulling_a_cosign_image_is_successful_and_doesn't_add_anything_to_the_cache
    --- FAIL: TestPull/pull_an_image (0.43s)
        pull_test.go:124:
                Error Trace:    /build/source/src/internal/packager/images/pull_test.go:124
                Error:          Received unexpected error:
                                Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
                Test:           TestPull/pull_an_image
    --- FAIL: TestPull/pulling_an_image_with_an_invalid_layer_in_the_cache_should_still_pull_the_image (0.43s)
        pull_test.go:184:
                Error Trace:    /build/source/src/internal/packager/images/pull_test.go:184
                Error:          Received unexpected error:
                                Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
                Test:           TestPull/pulling_an_image_with_an_invalid_layer_in_the_cache_should_still_pull_the_image
FAIL
FAIL    github.com/zarf-dev/zarf/src/internal/packager/images   0.449s
FAIL
```
