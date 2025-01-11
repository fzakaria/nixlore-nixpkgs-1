From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pwlf: 2.3.0 -> 2.4.0
Date: Sat, 11 Jan 2025 15:45:26 +0000
Message-ID: <372589.c2585307707@nixpkgs.nixlore.dev>
In-Reply-To: <372589@nixpkgs.nixlore.dev>
References: <372589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372589#issuecomment-2585307707
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn I never encountered such a situation!

![image](https://github.com/user-attachments/assets/bd1f15a9-df91-48a9-95e9-cf36fa81ddc3)

That rotating circle is rotating forever, and even `nixpkgs-review merge` is failing!
```
Traceback (most recent call last):
  File "/nix/store/p2ymzniqjrfs9ani3z2axl229kvxm9y5-nixpkgs-review-2.12.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/p2ymzniqjrfs9ani3z2axl229kvxm9y5-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/p2ymzniqjrfs9ani3z2axl229kvxm9y5-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/cli/__init__.py", line 344, in main
    return cast(str, args.func(args))
                     ^^^^^^^^^^^^^^^
  File "/nix/store/p2ymzniqjrfs9ani3z2axl229kvxm9y5-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/cli/merge.py", line 9, in merge_command
    github_client.merge_pr(get_current_pr())
  File "/nix/store/p2ymzniqjrfs9ani3z2axl229kvxm9y5-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 59, in merge_pr
    return self.put(f"/repos/NixOS/nixpkgs/pulls/{pr}/merge")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p2ymzniqjrfs9ani3z2axl229kvxm9y5-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 39, in put
    return self._request(path, "PUT")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p2ymzniqjrfs9ani3z2axl229kvxm9y5-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 29, in _request
    with urllib.request.urlopen(req) as resp:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/urllib/request.py", line 215, in urlopen
    return opener.open(url, data, timeout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/urllib/request.py", line 521, in open
    response = meth(req, response)
               ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/urllib/request.py", line 630, in http_response
    response = self.parent.error(
               ^^^^^^^^^^^^^^^^^^
  File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/urllib/request.py", line 559, in error
    return self._call_chain(*args)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/urllib/request.py", line 492, in _call_chain
    result = func(*args)
             ^^^^^^^^^^^
  File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/urllib/request.py", line 639, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 405: Method Not Allowed
```
