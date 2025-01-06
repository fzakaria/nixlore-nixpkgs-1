From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.monai-label: init at 0.8.4
Date: Mon, 06 Jan 2025 16:50:18 +0000
Message-ID: <352534.c2573504674@nixpkgs.nixlore.dev>
In-Reply-To: <352534@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534#issuecomment-2573504674
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build due to the recent Numpy 2 update (and another issue for itk).
```
Checking runtime dependencies for pydicom_seg-0.4.1-py3-none-any.whl
  - numpy<2.0.0,>=1.18.0 not satisfied by version 2.2.0
'nix log /nix/store/xw2q151a5kvn081xf1xpcrqnsfkw7vbz-python3.12-pydicom-seg-0.4.1.drv': https://paste.fliegendewurst.eu/sLo9Sb.log

Checking runtime dependencies for numpymaxflow-0.0.7-cp312-cp312-linux_x86_64.whl
  - numpy<2.0.0,>=1.26.0 not satisfied by version 2.2.0
'nix log /nix/store/nx58k3mqnxyqbj2ybbx9062gc7l3m4k0-python3.12-numpymaxflow-0.0.7.drv': https://paste.fliegendewurst.eu/gcvtka.log

Checking runtime dependencies for monai-1.4.0-cp312-cp312-linux_x86_64.whl
  - numpy<2.0,>=1.24 not satisfied by version 2.2.0
'nix log /nix/store/sclf8mj961flprfmfsdxhdxrg00p1634-python3.12-monai-1.4.0.drv': https://paste.fliegendewurst.eu/YKeg0d.log

make: *** [Makefile:156: all] Error 2
'nix log /nix/store/k8jybn327y8kggb24hs198xn53mpff0r-itk-5.4.1.drv': https://paste.fliegendewurst.eu/nfu0Lc.log
```
