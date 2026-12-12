From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: split dev output
Date: Sat, 12 Dec 2026 05:00:03 +0000
Message-ID: <568868.c7644920249@nixpkgs.nixlore.dev>
In-Reply-To: <568868@nixpkgs.nixlore.dev>
References: <568868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568868#issuecomment-7644920249
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤖 Authored by Claude on Mike's behalf

Following up: it is the swig 4.5 bump. SWIG 4.5 removed its Python 2 compat macros (`PyInt_*`, `PyString_*`), and both packages still use them in their wrapping code. The fixes are separate from this PR:

- #593451 fixes `python3Packages.itk` (already approved). It covers `ngff-zarr` and `multiscale-spatial-image`.
- #601166 fixes `python3Packages.gdcm` with the pending upstream patch. It covers `dicom2nifti`.

Between them they cover all ten failures in the review above. gdcm and dicom2nifti are built with #601166 on py313 and py314. The itk side is covered by the nixpkgs-review on #593451.
