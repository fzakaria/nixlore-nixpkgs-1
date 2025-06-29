From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 2.3.0 -> 2.4.0
Date: Sun, 29 Jun 2025 14:18:55 +0000
Message-ID: <398611.c3016742277@nixpkgs.nixlore.dev>
In-Reply-To: <398611@nixpkgs.nixlore.dev>
References: <398611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398611#issuecomment-3016742277
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CohenCyril would you find the following better?
```nix
  defaultVersion =
    let
      case = case: out: { inherit case out; };
    in
    with lib.versions;
    lib.switch coq.coq-version [
      (case (range "8.13" "8.20") "4.11.1")
      (case (range "8.12" "8.19") "4.10.0")
      (case (range "8.12" "8.18") "4.9.0")
      (case (range "8.12" "8.17") "4.8.0")
      (case (range "8.12" "8.16") "4.6.0")
      (case (range "8.8" "8.16") "4.5.2")
      (case (range "8.8" "8.12") "4.0.0")
      (case (range "8.7" "8.11") "3.4.2")
      (case (range "8.5" "8.6") "3.3.0")
    ] null;
```
we could even do
```nix
  defaultVersion =
    let
      I = case: arrow: out: { inherit case out; };
    in
    with lib.versions;
    lib.switch coq.coq-version [
      (I (range "8.13" "8.20") "=>" "4.11.1")
      (I (range "8.12" "8.19") "=>" "4.10.0")
      (I (range "8.12" "8.18") "=>" "4.9.0")
      (I (range "8.12" "8.17") "=>" "4.8.0")
      (I (range "8.12" "8.16") "=>" "4.6.0")
      (I (range "8.8" "8.16") "=>" "4.5.2")
      (I (range "8.8" "8.12") "=>" "4.0.0")
      (I (range "8.7" "8.11") "=>" "3.4.2")
      (I (range "8.5" "8.6") "=>" "3.3.0")
    ] null;
```
