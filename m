From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Fri, 18 Oct 2024 18:32:02 +0000
Message-ID: <349444.c2423023046@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2423023046
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be due to something in the flake itself?

For example, the following works:

```bash
nix-shell -p 'pkgs.quarto.override { extraPythonPackages = ps: with ps; [numpy pandas xarray];}'
```

Then use `quarto render` on the snippet below:

``````quarto
---
title: Render Test
---

# Test that rendering works.


```{python}
import numpy as np
import pandas as pd
import xarray as xr
data = xr.DataArray(np.random.randn(2, 3), dims=("x", "y"), coords={"x": [10, 20]})

data
```
``````

Should give you an html file with the python block rendered correctly.
