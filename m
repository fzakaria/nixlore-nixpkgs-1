From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.anndata: init at 0.11.4
Date: Thu, 26 Jun 2025 12:42:35 +0000
Message-ID: <418562.c3008360071@nixpkgs.nixlore.dev>
In-Reply-To: <418562@nixpkgs.nixlore.dev>
References: <418562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418562#issuecomment-3008360071
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418562`
Commit: `c598b74f4ae1d9ea905a97e5f8a3d0fd18b1c7bb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.anndata
- python313Packages.anndata.dist

  :white_check_mark: 2 packages built:

- python312Packages.anndata
- python312Packages.anndata.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.anndata
- python313Packages.anndata.dist

  :white_check_mark: 2 packages built:

- python312Packages.anndata
- python312Packages.anndata.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.anndata
- python312Packages.anndata.dist
- python313Packages.anndata
- python313Packages.anndata.dist

---

Error logs: `aarch64-darwin`

python312Packages.anndata
<pre>tests/test_x.py::test_setter_view[csc_array-csc_array]
tests/test_x.py::test_setter_view[ndarray-csc_array]
  /nix/store/15v37aad6wwh71h93vbnmcfpzlrpq0z6-python3.12-scipy-1.15.3/lib/python3.12/site-packages/scipy/sparse/_index.py:201: SparseEfficiencyWarning: Changing the sparsity structure of a csc_array is expensive. lil and dok are more efficient.
    self._set_arrayXarray_sparse(i, j, x)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_dask.py::test_dask_distributed_write[h5ad-sizes0]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[h5ad-sizes1]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[h5ad-sizes2]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[h5ad-sizes3]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[h5ad-sizes4]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[zarr-sizes0]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[zarr-sizes1]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[zarr-sizes2]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[zarr-sizes3]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_dask.py::test_dask_distributed_write[zarr-sizes4]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_io_elementwise.py::test_read_lazy_h5_cluster[csr]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
ERROR tests/test_io_elementwise.py::test_read_lazy_h5_cluster[csc]@dask - RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
= 3248 passed, 23 skipped, 74 xfailed, 303 warnings, 12 errors in 85.45s (0:01:25) =</pre>

---

The failures for python 3.13 seem to be a dependency not building, so unrelated to this PR.

The failures for aarch64-darwin look sandbox related. Do you think you can fix / skip them?
