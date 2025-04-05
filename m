From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kargo: 1.3.2 -> 1.4.0
Date: Sat, 05 Apr 2025 16:43:40 +0000
Message-ID: <396351.c2780921063@nixpkgs.nixlore.dev>
In-Reply-To: <396351@nixpkgs.nixlore.dev>
References: <396351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396351#issuecomment-2780921063
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reported error is:
```
Version string '1.4.0' not found!
The output was:
Client Version: devel+unknown.dirty
```

[package_url](https://github.com/NixOS/nixpkgs/blob/5f60733afa9be61f6656f2de5a3f9656d211407b/pkgs/by-name/ka/kargo/package.nix#L29), according to [this breaking change](https://github.com/akuity/kargo/commit/a3c6f8848cae8c42d384d335a9198c803ac2a0f1#diff-76ed074a9305c04054cdebb9e9aad2d818052b07091de1f20cad0bbac34ffb52), should now be `"github.com/akuity/kargo/pkg/x/version"`.

In theory this could be automated by evaluating the output of `make -qp | grep -oE 'VERSION_PACKAGE := [A-Za-z0-9./]+' | awk '{print $3}'` or equivalent, but I don't know if that's a good idea...
