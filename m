From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmodelica: v1.18.0 -> v1.25.1
Date: Fri, 27 Jun 2025 02:11:33 +0000
Message-ID: <420403.c3011118480@nixpkgs.nixlore.dev>
In-Reply-To: <420403@nixpkgs.nixlore.dev>
References: <420403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420403#issuecomment-3011118480
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, it appears that `MODELICAPATH` is incorrect. The compiler says:
```
getModelicaPath()
"/nix/store/79azp58ssi7yarlsl04a0m5k8rs2h846-omlibrary-1.25.1/lib/omlibrary"
```
Whereas the libraries appear to be in `/nix/store/79azp58ssi7yarlsl04a0m5k8rs2h846-omlibrary-1.25.1/.openmodelica/libraries/`. It appears that this came from the patching logic in `pkgs/applications/science/misc/openmodelica/combined/default.nix`. It would be great if someone could comment on how this is supposed to work.
