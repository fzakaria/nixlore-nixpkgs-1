From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Fri, 14 Feb 2025 15:35:30 +0000
Message-ID: <381453.c2659646233@nixpkgs.nixlore.dev>
In-Reply-To: <381453@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#issuecomment-2659646233
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can have a look, see if the dependency is fixable. The issue likely stems from pydicom's tests with pydicom-data failing, but the issue is slightly odd `pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the 'DICM' prefix is missing from the header. Use force=True to force reading.`

I've checked, and pydicom seems to find the file, so how could the header be wrong on darwin, but not on linux?
```
> DEBUG    pydicom:filereader.py:765 Reading File Meta Information preamble...
> DEBUG    pydicom:filereader.py:769 -0000068: 00 00 00 00 00 00 00 00...00 00 00 00 04 00 00 00
> DEBUG    pydicom:filereader.py:771 Reading File Meta Information prefix..
> =========================== short test summary info ============================
> ERROR tests/test_fileset.py::TestFileSet_Modify::test_remove_list - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
```
