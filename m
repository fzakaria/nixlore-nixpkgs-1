From: "pierreguillard" <pierreguillard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spectral_cube
Date: Wed, 25 Jun 2025 14:07:50 +0000
Message-ID: <419891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419891
X-GitHub-Login: pierreguillard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

with regions v 0.10: when trying to extract a sub cube with regions:

ds9_str = 'fk5; circle(13:48:52.4740, +26:35:34.500, 0.6")'
sub_cube = cube.subcube_from_ds9region(ds9_str)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
---------------------------------------------------------------------------
TypeError                                 Traceback (most recent call last)
Cell In[148], line 2
      1 ds9_str = 'fk5; circle(13:48:52.4740, +26:35:34.500, 0.6")'
----> 2 sub_cube = med_sub_vcube_H200S1.subcube_from_ds9region(ds9_str)

File /opt/homebrew/anaconda3/envs/jwst1.18.1/lib/python3.12/site-packages/spectral_cube/spectral_cube.py:2058, in BaseSpectralCube.subcube_from_ds9region(self, ds9_region, allow_empty)
   2055 else:
   2056     raise TypeError("{0} should be a DS9 string".format(ds9_region))
-> 2058 return self.subcube_from_regions(region_list, allow_empty)

File /opt/homebrew/anaconda3/envs/jwst1.18.1/lib/python3.12/site-packages/spectral_cube/spectral_cube.py:2166, in BaseSpectralCube.subcube_from_regions(self, region_list, allow_empty, minimize)
   2163 # by using ceil / floor above, we potentially introduced a NaN buffer
   2164 # that we can now crop out
   2165 if minimize:
-> 2166     return masked_subcube.minimal_subcube(spatial_only=True)
   2167 else:
   2168     return masked_subcube

File /opt/homebrew/anaconda3/envs/jwst1.18.1/lib/python3.12/site-packages/spectral_cube/spectral_cube.py:1890, in BaseSpectralCube.minimal_subcube(self, spatial_only)
   1881 """
   1882 Return the minimum enclosing subcube where the mask is valid
   1883 
   (...)   1887     Only compute the minimal subcube in the spatial dimensions
   1888 """
   1889 if self._mask is not None:
-> 1890     return self[self.subcube_slices_from_mask(self._mask,
   1891                                               spatial_only=spatial_only)]
   1892 else:
   1893     return self[:]

File /opt/homebrew/anaconda3/envs/jwst1.18.1/lib/python3.12/site-packages/spectral_cube/spectral_cube.py:1936, in BaseSpectralCube.subcube_slices_from_mask(self, region_mask, spatial_only)
   1933 if not include.any():
   1934     return (slice(0),)*3
-> 1936 slices = ndimage.find_objects(np.broadcast_arrays(include,
   1937                                                   self._data)[0])[0]
   1939 if spatial_only:
   1940     slices = (slice(None), slices[1], slices[2])

File /opt/homebrew/anaconda3/envs/jwst1.18.1/lib/python3.12/site-packages/scipy/ndimage/_measurements.py:308, in find_objects(input, max_label)
    305 if max_label < 1:
    306     max_label = input.max()
--> 308 return _nd_image.find_objects(input, max_label)

TypeError: 'numpy.bool' object cannot be interpreted as an integer
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.29.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/pf2nhia57wwz3sdz11wa6cmm1818ha5y-nixpkgs/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419891
