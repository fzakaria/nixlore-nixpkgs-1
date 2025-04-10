From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.plotly: 5.24.1 -> 6.0.1
Date: Thu, 10 Apr 2025 22:15:03 +0000
Message-ID: <397787.c2795282917@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787#issuecomment-2795282917
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably target staging given the number of dependents?

---

Numpy is seemingly not a propagated input:
```
>>> import plotly.express as px
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/mp69lphv7g6hbrz92zp1y3k6ilxwd809-python3.12-plotly-6.0.1/lib/python3.12/site-packages/plotly/express/__init__.py", line 10, in <module>
    raise ImportError(
ImportError: Plotly Express requires numpy to be installed. You can install numpy using pip with:

$ pip install numpy

Or install Plotly Express and its dependencies directly with:

$ pip install "plotly[express]"

You can also use Plotly Graph Objects to create a large number of charts without installing
numpy. See examples here: https://plotly.com/python/graph-objects/
```
---

Also pandas:
```
❯ python
Python 3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20241116] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import plotly.express as px
>>> fig = px.scatter(x=[0, 1, 2, 3, 4], y=[0, 1, 4, 9, 16])
Traceback (most recent call last):
  File "/nix/store/mp69lphv7g6hbrz92zp1y3k6ilxwd809-python3.12-plotly-6.0.1/lib/python3.12/site-packages/plotly/express/_core.py", line 1182, in to_named_series
    import pandas as pd
ModuleNotFoundError: No module named 'pandas'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/mp69lphv7g6hbrz92zp1y3k6ilxwd809-python3.12-plotly-6.0.1/lib/python3.12/site-packages/plotly/express/_chart_types.py", line 69, in scatter
    return make_figure(args=locals(), constructor=go.Scatter)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mp69lphv7g6hbrz92zp1y3k6ilxwd809-python3.12-plotly-6.0.1/lib/python3.12/site-packages/plotly/express/_core.py", line 2479, in make_figure
    args = build_dataframe(args, constructor)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mp69lphv7g6hbrz92zp1y3k6ilxwd809-python3.12-plotly-6.0.1/lib/python3.12/site-packages/plotly/express/_core.py", line 1727, in build_dataframe
    df_output, wide_id_vars = process_args_into_dataframe(
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mp69lphv7g6hbrz92zp1y3k6ilxwd809-python3.12-plotly-6.0.1/lib/python3.12/site-packages/plotly/express/_core.py", line 1380, in process_args_into_dataframe
    df_output[str(col_name)] = to_named_series(
                               ^^^^^^^^^^^^^^^^
  File "/nix/store/mp69lphv7g6hbrz92zp1y3k6ilxwd809-python3.12-plotly-6.0.1/lib/python3.12/site-packages/plotly/express/_core.py", line 1187, in to_named_series
    raise NotImplementedError(msg)
NotImplementedError: Pandas installation is required if no dataframe is provided.
```
---

Other than those issues, this seems to work correctly.
