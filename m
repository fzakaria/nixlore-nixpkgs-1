From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oapi-codegen: 1.13.4 -> 2.1.0
Date: Mon, 29 Apr 2024 17:45:18 +0000
Message-ID: <299788.c2083305298@nixpkgs.nixlore.dev>
In-Reply-To: <299788@nixpkgs.nixlore.dev>
References: <299788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299788#issuecomment-2083305298
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jamietanna for working on this  project!
If it helps, here is my workflow (which works if you have nix installed, see https://nixos.org/download/ otherwise, single-install works on non-NixOS).

1. Edit the `version` in the file and remove the hashes
2. run at the top of the repo
```
nix-build -A oapi-codegen
```
3. this gives the hash you should use (first the source, then run it again to get the vendorHash)
4. run the build again
5. use nixpkgs-review to test packages (it's the software that posts the above build message) and a good way to test other package that may depend on this one. 
```
 nixpkgs-review pr XXXXX
```
