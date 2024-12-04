From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Wed, 04 Dec 2024 01:10:48 +0000
Message-ID: <355973.c2515919849@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2515919849
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone wanting to follow along, here's what I used for testing:

```Nix
{ pkgs }:

let
  tag = "v7.7.13";
  rev = "refs/tags/${tag}";
in

{
  git = pkgs.fetchgit {
    url = "https://github.com/zpqrtbnk/test-repo";
    inherit tag;
    inherit rev;
  };
  github = pkgs.fetchFromGitHub {
    owner = "zpqrtbnk";
    repo = "test-repo";
    inherit tag;
    inherit rev;
  };
  github_git = pkgs.fetchFromGitHub {
    owner = "zpqrtbnk";
    repo = "test-repo";
    forceFetchGit = true;
    inherit tag;
    inherit rev;
  };
}
```

Comment/uncomment tag and rev as needed to cover the different cases.
