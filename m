From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: 545.29.02 -> 545.29.06
Date: Tue, 28 Nov 2023 14:40:49 +0000
Message-ID: <269262.c1829981940@nixpkgs.nixlore.dev>
In-Reply-To: <269262@nixpkgs.nixlore.dev>
References: <269262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269262#issuecomment-1829981940
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That'd be something like:
```nix
fetchFromGithubOrNvidia = { owner, repo, rev, ... }@args:
  let
    args' = builtins.removeAttrs args [ "owner" "repo" "rev" ];
    baseUrl = "https://github.com/${owner}/${repo}";
  in
  fetchzip (args' // {
    urls = [
      "${baseUrl}/archive/${rev}.tar.gz"
      "https://download.nvidia.com/XFree86/${repo}/${repo}-${rev}.tar.bz2"
    ];
    # github and nvidia use different compression algorithms,
    #  use an invalid file extension to force detection.
    extension = "tar.??";
  });
```
