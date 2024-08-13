From: "Panakotta00" <Panakotta00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sdrpp: Fix SoapySDR dependency
Date: Tue, 13 Aug 2024 13:17:04 +0000
Message-ID: <334384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334384
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

SDR++ currently uses the `soapysdr` package which is intended to be used by module integrations.
Instead software depending on the full `soapysdr`-Suite should rely on `soapysdr-with-plugins`.
This is necessary to allow adding additional SoapySDR Plugins using overlays/overrides, otherwise SDR++ will try to use SoapySDR with no Plugins available.

## Things done

Changed the `soapysdr` dependency with `soapysdr-with-plugins`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334384
base-commit: 629a4897b4958007685be4ebd8e47a0bcdc2cd3b
