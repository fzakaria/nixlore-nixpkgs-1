From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.tensorflow-datasets: 4.9.7 -> 4.9.8
Date: Wed, 23 Apr 2025 16:57:59 +0000
Message-ID: <376040.c2824952163@nixpkgs.nixlore.dev>
In-Reply-To: <376040@nixpkgs.nixlore.dev>
References: <376040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376040#issuecomment-2824952163
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of the now-merged `mlcroissant` addition in https://github.com/NixOS/nixpkgs/pull/401172, dropped the tests removed where `mlcroissant` was missing.

It now fails again with other errors:

```
       > FAILED tensorflow_datasets/testing/test_utils_test.py::test_dummy_croissant_file[entries0-expected_records0] - TypeError: FileObject.__init__() got an unexpected keyword argument 'encodi...
       > FAILED tensorflow_datasets/testing/test_utils_test.py::test_dummy_croissant_file[entries1-expected_records1] - TypeError: FileObject.__init__() got an unexpected keyword argument 'encodi...
       > FAILED tensorflow_datasets/testing/test_utils_test.py::test_dummy_croissant_file[entries2-expected_records2] - TypeError: FileObject.__init__() got an unexpected keyword argument 'encodi...
       > FAILED tensorflow_datasets/testing/test_utils_test.py::test_dummy_croissant_file[None-expected_records3] - TypeError: FileObject.__init__() got an unexpected keyword argument 'encodi...
```

I attached the full log (zstd-compressed).
[build.log](https://github.com/user-attachments/files/19872718/build.log)
