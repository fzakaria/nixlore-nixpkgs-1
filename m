From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Tue, 04 Mar 2025 02:52:29 +0000
Message-ID: <338281.rc1978524488@nixpkgs.nixlore.dev>
In-Reply-To: <338281.rc1852681281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.rc1852681281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1978524488
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +buildGoModule rec {
> +  pname = "nesting";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "gitlab-org/fleeting";

Hmm apparently `fetchFromGitLab` isn't happy with that.

```
trying https://gitlab.com/api/v4/projects/fleeting%2Fgitlab-org%2Fnesting/repository/archive.tar.gz?sha=refs%2Ftags%2Fv0.3.0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/8fngd1ki35x8w7vlrqszjphd7jkrghfx-source.drv' failed with exit code 1;
       last 19 log lines:
       >
       > trying https://gitlab.com/api/v4/projects/fleeting%2Fgitlab-org%2Fnesting/repository/archive.tar.gz?sha=refs%2Ftags%2Fv0.3.0
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/8fngd1ki35x8w7vlrqszjphd7jkrghfx-source.drv'.
error: 1 dependencies of derivation '/nix/store/1hhwv4ngchwhgiasvql361fc4ddbiwns-nesting-0.3.0-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ipqvqy7bz1lj5igdkz1ikmks52v2bl0m-nesting-0.3.0.drv' failed to build
```

https://logs.ofborg.org/?key=nixos/nixpkgs.338281&attempt_id=140ab5b8-908b-497f-9e55-828c7ed933e7

Group got put before owner in the URL?
