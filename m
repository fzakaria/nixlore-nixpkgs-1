From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Openbabel
Date: Fri, 02 Aug 2024 08:28:26 +0000
Message-ID: <325741.c2264851240@nixpkgs.nixlore.dev>
In-Reply-To: <325741@nixpkgs.nixlore.dev>
References: <325741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325741#issuecomment-2264851240
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is exactly this line and Python 3.12, which removed distutils: https://github.com/openbabel/openbabel/blob/master/scripts/CMakeLists.txt#L114
We can work around it by setting `PYTHON_INSTDIR` in CMake , but I didn't manage to get the Python bindings to build again, as the nix expression also crafts a custom `setup.py` like that: 
```python
from setuptools import setup

setup(
    name = 'pyopenbabel',
    version = '3.2b1',
    packages = ['openbabel'],
    package_data = {'openbabel' : ['_openbabel.so']}
)
```
