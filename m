From: "yarny2024" <yarny2024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: build from source
Date: Thu, 13 Jun 2024 14:48:09 +0000
Message-ID: <319579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319579
X-GitHub-Login: yarny2024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the current implementation works, it'd be nice if we could build signal from source.
Something I've tried experimenting is the following:
```
{mkYarnPackage, fetchFromGitHub}:

mkYarnPackage rec {
    pname = "signalapp";
    version = "7.12.0";

    src = fetchFromGitHub {
        owner = "signalapp";
        repo = "Signal-Desktop";
        rev = "ccad9a8f0137941f6f69eadc02e0fe718709a503";
        hash = "sha256-FRVlOxqnvYl5cujio9WOD9Vs6XiLBn3KGNWRNy5vSaQ=";
        fetchSubmodules = true;
    };
}
```
but it errors out with something that [should? have be solved](https://discourse.nixos.org/t/mkyarnpackage-lockfile-has-incorrect-entry/21586) if I understand correctly.

Also, the [arm version](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix) has not been updated by r-ryantm.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319579
