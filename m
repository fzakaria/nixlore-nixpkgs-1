From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mne: 1.9.0 -> 1.9.0-unstable-2025-05-01, unbreak
Date: Sat, 03 May 2025 00:33:53 +0000
Message-ID: <403725.c2848318395@nixpkgs.nixlore.dev>
In-Reply-To: <403725@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725#issuecomment-2848318395
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python312Packages.mne` fails with:
```
=========================== short test summary info ============================
FAILED mne/preprocessing/tests/test_fine_cal.py::test_fine_cal_systems[kit] - AssertionError: Shielding factor not 2.100 <= 2.847 < 2.800
```
`python313Packages.mne` fails from `python312Packages.h5io`:
```
___________________________ test_state_with_pathlib ____________________________
h5io/tests/test_io.py:363: in test_state_with_pathlib
    path_obj_reload = read_hdf5(
h5io/_h5io.py:485: in read_hdf5
    return _read(fid)
h5io/_h5io.py:479: in _read
    return _triage_read(fid[title], slash=slash)
h5io/_h5io.py:552: in _triage_read
    return _setstate(
h5io/_h5io.py:885: in _setstate
    setattr(obj, k, v)
E   AttributeError: property '_raw_path' of 'PosixPath' object has no setter
------------- generated xml file: /build/source/junit-results.xml --------------
```
