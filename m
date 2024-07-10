From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Wed, 10 Jul 2024 22:01:51 +0000
Message-ID: <325181.c2221603493@nixpkgs.nixlore.dev>
In-Reply-To: <325181@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#issuecomment-2221603493
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI: I did try your suggestion with the `1.2` version and it got passed the initial `distutils` error, but later failed to build with 
```
libtorrent-rasterbar> Making all in python
libtorrent-rasterbar> make[2]: Entering directory '/build/source/bindings/python'
libtorrent-rasterbar> /nix/store/m22r7gsvm4w3ib3y2jcsnx0l7mis050q-python3-3.12.4-env/bin/python ./setup.py build
libtorrent-rasterbar> /build/source/bindings/python/src/converters.cpp: In static member function ‘static void to_string_view::construct(PyObject*, boost::python::converter::rvalue_from_python_stage1_data*)’:
libtorrent-rasterbar> /build/source/bindings/python/src/converters.cpp:159:63: error: ‘PyUnicode_AS_DATA’ was not declared in this scope; did you mean ‘PyUnicode_DATA’?
libtorrent-rasterbar>   159 |             data->convertible = new (storage) lt::string_view(PyUnicode_AS_DATA(x)libtorrent-rasterbar>       |                                                               PyUnicode_DATA
libtorrent-rasterbar> /build/source/bindings/python/src/converters.cpp:159:85: error: ‘PyUnicode_GET_DATA_SIZE’ was not declared in this scope
libtorrent-rasterbar>   159 |             data->convertible = new (storage) lt::string_view(PyUnicode_AS_DATA(x), PyUnicode_GET_DATA_SIZE(x));
libtorrent-rasterbar>       |                                                                                     ^~~~~~~~~~~~~~~~~~~~~~~
libtorrent-rasterbar> error: command '/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/g++' failed with exit code 1
```
So, yeah, seems broken either way
