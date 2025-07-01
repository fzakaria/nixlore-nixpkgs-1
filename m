From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 13:26:41 +0000
Message-ID: <419604.c3024019369@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3024019369
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another "strangeness" with this derivation. I changed the version variable to `0.1.171` without changing anything else. It built and reports 0.1.171 with `opencode --version`, but it didn't say that any of the hashes were incorrect. idk if its just the diff of 169 vs 171 that has the same hashes, or if its the derivation that masks the version and forces the version into the binary via `-Xmain.Version` and `--define OPENCODE_VERSION`.

hash is definitely different for 0.1.171, so **something's wrong**

```
❯ , nurl https://github.com/sst/opencode v0.1.171
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:sst/opencode/v0.1.171
fetchFromGitHub {
  owner = "sst";
  repo = "opencode";
  rev = "v0.1.171";
  hash = "sha256-aQ9fjFko1/6DshNpNuLaJP89RGIzRgFPMRINxclDX0w=";
}
```
