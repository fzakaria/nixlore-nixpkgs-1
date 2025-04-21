From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.pyqt5
Date: Mon, 21 Apr 2025 16:27:29 +0000
Message-ID: <383885.c2818946009@nixpkgs.nixlore.dev>
In-Reply-To: <383885@nixpkgs.nixlore.dev>
References: <383885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383885#issuecomment-2818946009
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof So I dug deeper into the timestamp differences and discovered the root cause for this timestamp differences: it's in the wheel building process handled by [sip](https://github.com/Python-SIP/sip). Looking at the code in [builder.py lines 222-235](https://github.com/Python-SIP/sip/blob/350f56b80fe8a4d027ad6b301be607cc8c921a19/sipbuild/builder.py#L222-L235), I found that they're using Python's `ZipFile` without specifying fixed timestamps - just the default `zf.write(name)` which captures the current system time for each file.
Since these files get created at different times during the build process, we end up with non-deterministic timestamps in the wheel. 
I've modified the `ZipFile` creation in `sip` to use a fixed timestamp via `ZipInfo` objects, respecting the `SOURCE_DATE_EPOCH` convention. After implementing this fix, I was able to remove my initial patch to `mk_distinfo` in `pyqt5`, and the builds are now deterministic with consistent file ordering in `RECORD`.

I'll update the PR shortly so you can review and test this.
