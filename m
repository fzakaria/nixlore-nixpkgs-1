From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.numpy test failure: AssertionError: Arrays are not almost equal up to 2 ULP (max difference is 3 ULP)
Date: Wed, 20 Dec 2023 11:51:26 +0000
Message-ID: <275626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275626
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

While building pythonPackages.numpy, a test failed with the following error:
```
=================================== FAILURES ===================================
__________________ TestAccuracy.test_validate_transcendentals __________________
[gw13] linux -- Python 3.11.6 /nix/store/9d6iqi5hrcp5f9ihdqqncqvln55dkswm-python3-3.11.6/bin/python3.11

self = <numpy.core.tests.test_umath_accuracy.TestAccuracy object at 0x7fff67e7a510>

    @platform_skip
    def test_validate_transcendentals(self):
        with np.errstate(all='ignore'):
            data_dir = path.join(path.dirname(__file__), 'data')
            files = os.listdir(data_dir)
            files = list(filter(lambda f: f.endswith('.csv'), files))
            for filename in files:
                filepath = path.join(data_dir, filename)
                with open(filepath) as fid:
                    file_without_comments = (r for r in fid if not r[0] in ('$', '#'))
                    data = np.genfromtxt(file_without_comments,
                                         dtype=('|S39','|S39','|S39',int),
                                         names=('type','input','output','ulperr'),
                                         delimiter=',',
                                         skip_header=1)
                    npname = path.splitext(filename)[0].split('-')[3]
                    npfunc = getattr(np, npname)
                    for datatype in np.unique(data['type']):
                        data_subset = data[data['type'] == datatype]
                        inval  = np.array(str_to_float(data_subset['input'].astype(str), data_subset['type'].astype(str)), dtype=eval(datatype))
                        outval = np.array(str_to_float(data_subset['output'].astype(str), data_subset['type'].astype(str)), dtype=eval(datatype))
                        perm = np.random.permutation(len(inval))
                        inval = inval[perm]
                        outval = outval[perm]
                        maxulperr = data_subset['ulperr'].max()
>                       assert_array_max_ulp(npfunc(inval), outval, maxulperr)
E                       AssertionError: Arrays are not almost equal up to 2 ULP (max difference is 3 ULP)

lib/python3.11/site-packages/numpy/core/tests/test_umath_accuracy.py:66: AssertionError
```
### Build log

Full build log: https://gist.github.com/someplaceguy/c179632dd04a99077dd328494d21b0b8

### Additional context

I suspect this has something to do with the fact that I have the following in my system configuration:
```Nix
nixpkgs = {
  localSystem = {
    gcc = {
      arch = "znver1";
      tune = "znver1";
    };
    system = "x86_64-linux";
  };
};
```
That is, my system is being compiled with support for additional instruction set extensions (such as some SSE* and AVX* extensions) compared to a generic x86-64 target. In the past, this has caused similar precision/rounding issues in the floating point code of other packages, which had to be fixed.

### Notify maintainers

cc @FRidh @mweinelt

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275626
