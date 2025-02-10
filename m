From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.dicom2nifti
Date: Mon, 10 Feb 2025 16:09:33 +0000
Message-ID: <380931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380931
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. nix build github:nixos/nixpkgs/master#python312Packages.dicom2nifti

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287922456

### Relevant log output
```console
dicom2nifti>         ----------
dicom2nifti>         plugin : str, optional
dicom2nifti>             If not used (default) then return all available plugins, otherwise
dicom2nifti>             only return the plugin with a matching name (if it's available).
dicom2nifti>
dicom2nifti>         Returns
dicom2nifti>         -------
dicom2nifti>         dict[str, DecodeFunction] | dict[str, EncodeFunction]
dicom2nifti>             A dict of available {plugin name: decode/encode function} that can
dicom2nifti>             be used to decode/encode the corresponding pixel data.
dicom2nifti>         """
dicom2nifti>         if self._decoder and not self.UID.is_encapsulated:
dicom2nifti>             return {}  # type: ignore[return-value]
dicom2nifti>
dicom2nifti>         if plugin:
dicom2nifti>             if plugin in self.available_plugins:
dicom2nifti>                 return {plugin: self._available[plugin]}
dicom2nifti>
dicom2nifti>             if deps := self._unavailable.get(plugin, None):
dicom2nifti>                 missing = deps[0]
dicom2nifti>                 if len(deps) > 1:
dicom2nifti>                     missing = f"{', '.join(deps[:-1])} and {deps[-1]}"
dicom2nifti>
dicom2nifti>                 if self._decoder:
dicom2nifti>                     raise RuntimeError(
dicom2nifti>                         f"Unable to decompress '{self.UID.name}' pixel data because "
dicom2nifti>                         f"the specified plugin is missing dependencies:\n\t{plugin} "
dicom2nifti>                         f"- requires {missing}"
dicom2nifti>                     )
dicom2nifti>
dicom2nifti>                 raise RuntimeError(
dicom2nifti>                     f"Unable to compress the pixel data using '{self.UID.name}' because "
dicom2nifti>                     f"the specified plugin is missing dependencies:\n\t{plugin} "
dicom2nifti>                     f"- requires {missing}"
dicom2nifti>                 )
dicom2nifti>
dicom2nifti>             msg = (
dicom2nifti>                 f"No plugin named '{plugin}' has been added to '{self.UID.keyword}"
dicom2nifti>                 f"{type(self).__name__}'"
dicom2nifti>             )
dicom2nifti>             if self._available:
dicom2nifti>                 msg += f", available plugins are: {', '.join(self.available_plugins)}"
dicom2nifti>
dicom2nifti>             raise ValueError(msg)
dicom2nifti>
dicom2nifti>         if self._available:
dicom2nifti>             return self._available.copy()
dicom2nifti>
dicom2nifti>         missing = "\n".join([f"\t{s}" for s in self.missing_dependencies])
dicom2nifti>         if self._decoder:
dicom2nifti> >           raise RuntimeError(
dicom2nifti>                 f"Unable to decompress '{self.UID.name}' pixel data because all "
dicom2nifti>                 f"plugins are missing dependencies:\n{missing}"
dicom2nifti>             )
dicom2nifti> E           RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless Only)' pixel data because all plugins are missing dependencies:
dicom2nifti> E                  gdcm - requires gdcm>=3.0.10
dicom2nifti> E                  pylibjpeg - requires pylibjpeg>=2.0 and pylibjpeg-openjpeg>=2.0
dicom2nifti> E                  pillow - requires numpy and pillow>=10.0
dicom2nifti>
dicom2nifti> /nix/store/5q13gxrdlfn860acrc5ms9jrmqzkdk7r-python3.12-pydicom-3.0.1/lib/python3.12/site-packages/pydicom/pixels/common.py:257: RuntimeError
dicom2nifti> ____________________ TestConversionDicom.test_gantry_option ____________________
dicom2nifti>
dicom2nifti> self = <tests.test_script_dicom2nifti.TestConversionDicom testMethod=test_gantry_option>
dicom2nifti>
dicom2nifti>     def test_gantry_option(self):
dicom2nifti>         tmp_output_dir = tempfile.mkdtemp()
dicom2nifti>         script_file = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
dicom2nifti>                                    'scripts',
dicom2nifti>                                    'dicom2nifti')
dicom2nifti>         assert os.path.isfile(script_file)
dicom2nifti>
dicom2nifti>         try:
dicom2nifti>             if sys.version_info > (3, 0):
dicom2nifti>                 from importlib.machinery import SourceFileLoader
dicom2nifti>                 dicom2nifti_module = SourceFileLoader("dicom2nifti_script", script_file).load_module()
dicom2nifti>             else:
dicom2nifti>                 import imp
dicom2nifti>                 dicom2nifti_module = imp.load_source('dicom2nifti_script', script_file)
dicom2nifti>             dicom2nifti_module.main(['-G', test_data.FAILING_ORHTOGONAL, tmp_output_dir])
dicom2nifti> >           assert os.path.isfile(os.path.join(tmp_output_dir, "4_dicom2nifti.nii.gz"))
dicom2nifti> E           AssertionError: assert False
dicom2nifti> E            +  where False = <function isfile at 0x7ffff7214720>('/build/tmpa4llb_lq/4_dicom2nifti.nii.gz')
dicom2nifti> E            +    where <function isfile at 0x7ffff7214720> = <module 'posixpath' (frozen)>.isfile
dicom2nifti> E            +      where <module 'posixpath' (frozen)> = os.path
dicom2nifti> E            +    and   '/build/tmpa4llb_lq/4_dicom2nifti.nii.gz' = <function join at 0x7ffff7214fe0>('/build/tmpa4llb_lq', '4_dicom2nifti.nii.gz')
dicom2nifti> E            +      where <function join at 0x7ffff7214fe0> = <module 'posixpath' (frozen)>.join
dicom2nifti> E            +        where <module 'posixpath' (frozen)> = os.path
dicom2nifti>
dicom2nifti> tests/test_script_dicom2nifti.py:53: AssertionError
dicom2nifti> ----------------------------- Captured stderr call -----------------------------
dicom2nifti> Traceback (most recent call last):
dicom2nifti>   File "/build/source/dicom2nifti/convert_dir.py", line 86, in convert_directory
dicom2nifti>     convert_dicom.dicom_array_to_nifti(dicom_input, nifti_file, reorient)
dicom2nifti>   File "/build/source/dicom2nifti/convert_dicom.py", line 119, in dicom_array_to_nifti
dicom2nifti>     results = convert_generic.dicom_to_nifti(dicom_list, output_file)
dicom2nifti>               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/convert_generic.py", line 274, in dicom_to_nifti
dicom2nifti>     data = common.get_volume_pixeldata(dicom_input)
dicom2nifti>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 313, in get_volume_pixeldata
dicom2nifti>     slice_data = _get_slice_pixeldata(slice_copy)
dicom2nifti>                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 355, in _get_slice_pixeldata
dicom2nifti>     return apply_scaling(data, dicom_slice)
dicom2nifti>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 509, in apply_scaling
dicom2nifti>     return do_scaling(data, rescale_slope, rescale_intercept)
dicom2nifti>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 540, in do_scaling
dicom2nifti>     minimum_required = min([minimum_required, minimum_required * rescale_slope + rescale_intercept,
dicom2nifti>                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
dicom2nifti> OverflowError: Python integer -1024 out of bounds for uint16
dicom2nifti> __________________ TestConversionDicom.test_gantry_resampling __________________
dicom2nifti>
dicom2nifti> self = <tests.test_script_dicom2nifti.TestConversionDicom testMethod=test_gantry_resampling>
dicom2nifti>
dicom2nifti>     def test_gantry_resampling(self):
dicom2nifti>         tmp_output_dir = tempfile.mkdtemp()
dicom2nifti>         script_file = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
dicom2nifti>                                    'scripts',
dicom2nifti>                                    'dicom2nifti')
dicom2nifti>         assert os.path.isfile(script_file)
dicom2nifti>
dicom2nifti>         try:
dicom2nifti>             if sys.version_info > (3, 0):
dicom2nifti>                 from importlib.machinery import SourceFileLoader
dicom2nifti>                 dicom2nifti_module = SourceFileLoader("dicom2nifti_script", script_file).load_module()
dicom2nifti>             else:
dicom2nifti>                 import imp
dicom2nifti>                 dicom2nifti_module = imp.load_source('dicom2nifti_script', script_file)
dicom2nifti>             dicom2nifti_module.main(['-G', '-r', '-o', '1', '-p', '-1000', test_data.FAILING_ORHTOGONAL, tmp_output_dir])
dicom2nifti> >           assert os.path.isfile(os.path.join(tmp_output_dir, "4_dicom2nifti.nii.gz"))
dicom2nifti> E           AssertionError: assert False
dicom2nifti> E            +  where False = <function isfile at 0x7ffff7214720>('/build/tmpd54itw0a/4_dicom2nifti.nii.gz')
dicom2nifti> E            +    where <function isfile at 0x7ffff7214720> = <module 'posixpath' (frozen)>.isfile
dicom2nifti> E            +      where <module 'posixpath' (frozen)> = os.path
dicom2nifti> E            +    and   '/build/tmpd54itw0a/4_dicom2nifti.nii.gz' = <function join at 0x7ffff7214fe0>('/build/tmpd54itw0a', '4_dicom2nifti.nii.gz')
dicom2nifti> E            +      where <function join at 0x7ffff7214fe0> = <module 'posixpath' (frozen)>.join
dicom2nifti> E            +        where <module 'posixpath' (frozen)> = os.path
dicom2nifti>
dicom2nifti> tests/test_script_dicom2nifti.py:76: AssertionError
dicom2nifti> ----------------------------- Captured stderr call -----------------------------
dicom2nifti> Traceback (most recent call last):
dicom2nifti>   File "/build/source/dicom2nifti/convert_dir.py", line 86, in convert_directory
dicom2nifti>     convert_dicom.dicom_array_to_nifti(dicom_input, nifti_file, reorient)
dicom2nifti>   File "/build/source/dicom2nifti/convert_dicom.py", line 119, in dicom_array_to_nifti
dicom2nifti>     results = convert_generic.dicom_to_nifti(dicom_list, output_file)
dicom2nifti>               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/convert_generic.py", line 274, in dicom_to_nifti
dicom2nifti>     data = common.get_volume_pixeldata(dicom_input)
dicom2nifti>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 313, in get_volume_pixeldata
dicom2nifti>     slice_data = _get_slice_pixeldata(slice_copy)
dicom2nifti>                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 355, in _get_slice_pixeldata
dicom2nifti>     return apply_scaling(data, dicom_slice)
dicom2nifti>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 509, in apply_scaling
dicom2nifti>     return do_scaling(data, rescale_slope, rescale_intercept)
dicom2nifti>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dicom2nifti>   File "/build/source/dicom2nifti/common.py", line 540, in do_scaling
dicom2nifti>     minimum_required = min([minimum_required, minimum_required * rescale_slope + rescale_intercept,
dicom2nifti>                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
dicom2nifti> OverflowError: Python integer -1024 out of bounds for uint16
dicom2nifti> =============================== warnings summary ===============================
dicom2nifti> tests/test_generic.py::TestConversionGeneric::test_not_a_volume
dicom2nifti>   /build/source/dicom2nifti/convert_generic.py:43: RuntimeWarning: invalid value encountered in divide
dicom2nifti>     current_direction = current_direction / numpy.linalg.norm(current_direction)
dicom2nifti>
dicom2nifti> tests/test_script_dicom2nifti.py::TestConversionDicom::test_compression_function
dicom2nifti> tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_option
dicom2nifti> tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_resampling
dicom2nifti> tests/test_script_dicom2nifti.py::TestConversionDicom::test_main_function
dicom2nifti> tests/test_script_dicom2nifti.py::TestConversionDicom::test_multiframe_option
dicom2nifti> tests/test_script_dicom2nifti.py::TestConversionDicom::test_reorientation_function
dicom2nifti>   <frozen importlib._bootstrap>:530: DeprecationWarning: the load_module() method is deprecated and slated for removal in Python 3.12; use exec_module() instead
dicom2nifti>
dicom2nifti> tests/test_siemens.py::TestConversionSiemens::test_is_classic_4d
dicom2nifti> tests/test_siemens.py::TestConversionSiemens::test_is_mosaic
dicom2nifti>   /build/source/dicom2nifti/convert_siemens.py:282: RuntimeWarning: invalid value encountered in divide
dicom2nifti>     current_direction = current_direction / numpy.linalg.norm(current_direction)
dicom2nifti>
dicom2nifti> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
dicom2nifti> =========================== short test summary info ============================
dicom2nifti> FAILED tests/test_common.py::TestConversionCommon::test_validate_orthogonal_disabled - OverflowError: Python integer -1024 out of bounds for uint16
dicom2nifti> FAILED tests/test_dicom.py::TestConversionDicom::test_anatomical - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
dicom2nifti> FAILED tests/test_dicom.py::TestConversionGantryTilted::test_resampling - OverflowError: Python integer -1024 out of bounds for uint16
dicom2nifti> FAILED tests/test_dicom2nifti.py::TestConversionDicom::test_main_function - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
dicom2nifti> FAILED tests/test_generic.py::TestConversionGeneric::test_compressed_j2k - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
dicom2nifti> FAILED tests/test_generic.py::TestConversionGeneric::test_not_a_volume - OverflowError: Python integer -1024 out of bounds for uint16
dicom2nifti> FAILED tests/test_generic.py::TestConversionGeneric::test_rgb - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
dicom2nifti> FAILED tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_option - AssertionError: assert False
dicom2nifti> FAILED tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_resampling - AssertionError: assert False
dicom2nifti> ============= 9 failed, 54 passed, 1 skipped, 9 warnings in 4.66s ==============
error: builder for '/nix/store/lgpnzk1ijh5jydbigj4kxf8c5x3ilgv1-python3.12-dicom2nifti-2.5.1.drv' failed with exit code 1;
       last 25 log lines:
       > tests/test_script_dicom2nifti.py::TestConversionDicom::test_compression_function
       > tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_option
       > tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_resampling
       > tests/test_script_dicom2nifti.py::TestConversionDicom::test_main_function
       > tests/test_script_dicom2nifti.py::TestConversionDicom::test_multiframe_option
       > tests/test_script_dicom2nifti.py::TestConversionDicom::test_reorientation_function
       >   <frozen importlib._bootstrap>:530: DeprecationWarning: the load_module() method is deprecated and slated for removal in Python 3.12; use exec_module() instead
       >
       > tests/test_siemens.py::TestConversionSiemens::test_is_classic_4d
       > tests/test_siemens.py::TestConversionSiemens::test_is_mosaic
       >   /build/source/dicom2nifti/convert_siemens.py:282: RuntimeWarning: invalid value encountered in divide
       >     current_direction = current_direction / numpy.linalg.norm(current_direction)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_common.py::TestConversionCommon::test_validate_orthogonal_disabled - OverflowError: Python integer -1024 out of bounds for uint16
       > FAILED tests/test_dicom.py::TestConversionDicom::test_anatomical - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
       > FAILED tests/test_dicom.py::TestConversionGantryTilted::test_resampling - OverflowError: Python integer -1024 out of bounds for uint16
       > FAILED tests/test_dicom2nifti.py::TestConversionDicom::test_main_function - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
       > FAILED tests/test_generic.py::TestConversionGeneric::test_compressed_j2k - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
       > FAILED tests/test_generic.py::TestConversionGeneric::test_not_a_volume - OverflowError: Python integer -1024 out of bounds for uint16
       > FAILED tests/test_generic.py::TestConversionGeneric::test_rgb - RuntimeError: Unable to decompress 'JPEG 2000 Image Compression (Lossless O...
       > FAILED tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_option - AssertionError: assert False
       > FAILED tests/test_script_dicom2nifti.py::TestConversionDicom::test_gantry_resampling - AssertionError: assert False
       > ============= 9 failed, 54 passed, 1 skipped, 9 warnings in 4.66s ==============
       For full logs, run 'nix log /nix/store/lgpnzk1ijh5jydbigj4kxf8c5x3ilgv1-python3.12-dicom2nifti-2.5.1.drv'.
```
### Additional context

I suspect the missing test dependencies as the culprit but i didnt test it yet.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
The package maintainer: @bcdarwin

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380931
