From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 16:49:04 +0000
Message-ID: <268746.r1742523114@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#pullrequestreview-1742523114
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```console
nixpkgs on  fix/torch-choose-args [$] took 1h28m29s 
❯ nix build -f './.' --arg config '{ allowUnfree = true; }' -L --print-out-paths python3Packages.torch python3Packages.torchWithCuda python3Packages.torchWithRocm
/nix/store/xgfm0iy0d174qlx5i3qki9klycpacb91-python3.11-torch-2.0.1
/nix/store/3q14mnr45i4nd4mswxgg3hrma8i44045-python3.11-torch-2.0.1
/nix/store/cfh6yc237lwhafjdaigqykxvqcnknxkx-python3.11-torch-2.0.1

nixpkgs on  fix/torch-choose-args [$] took 4s 
❯ nix build -f './.' --arg config '{ allowUnfree = true; cudaSupport = true; }' -L --print-out-paths python3Packages.torch
/nix/store/3q14mnr45i4nd4mswxgg3hrma8i44045-python3.11-torch-2.0.1

nixpkgs on  fix/torch-choose-args [$] 
❯ nix build -f './.' --arg config '{ rocmSupport = true; }' -L --print-out-paths python3Packages.torch
/nix/store/cfh6yc237lwhafjdaigqykxvqcnknxkx-python3.11-torch-2.0.1
```

Reviewed-by: Madouura <Madouura@users.noreply.github.com>
