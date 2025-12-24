From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openllm: broken python3/cattrs override
Date: Wed, 24 Dec 2025 23:15:33 +0000
Message-ID: <376692.c3690600203@nixpkgs.nixlore.dev>
In-Reply-To: <376692@nixpkgs.nixlore.dev>
References: <376692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376692#issuecomment-3690600203
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently even after fixing the rev / tag mixup, the build fails with
```

 nix build .#openllm
error: Cannot build '/nix/store/y1v6kjn5mab0bfkx1d37hlpigrbjgwra-python3.13-cattrs-23.1.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/v6j8rwq5261c9ak0krgkkrj0r0dlxsfp-python3.13-cattrs-23.1.2-dist
         /nix/store/yl3ydd0amz2p06r5a3nja7l3mf2fpixx-python3.13-cattrs-23.1.2
       Last 25 log lines:
       >      bytes=b'',
       >      an_int=0,
       >      a_float=0.0,
       >      a_dict={},
       >      a_list=[],
       >      a_homogenous_tuple=(),
       >      a_hetero_tuple=('', 0, 0.0),
       >      a_counter=Counter(),
       >      a_mapping={},
       >      a_mutable_mapping={},
       >      a_sequence=[],
       >      a_mutable_sequence=[],
       >      a_set=set(),
       >      a_mutable_set=set(),
       >      a_frozenset=frozenset(),
       >      an_int_enum=<AnIntEnum.A: 1>,
       >      a_str_enum=<AStringEnum.A: 'a'>,
       >      a_datetime=datetime.datetime(2000, 1, 1, 0, 0, tzinfo=datetime.timezone.utc),
       >      a_string_enum_dict={},
       >      a_bytes_dict={}),  # or any other generated value
       > )
       >
       > You can reproduce this example by temporarily adding @reproduce_failure('6.136.9', b'AXica0hwZNBgQIAGVC4YOLFfcGQEQgYYZGAAAI1ABRU=') as a decorator on your test case
       > FAILED tests/test_typeddicts.py::test_rename - ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
       > ====== 6 failed, 384 passed, 1 skipped, 15 xfailed, 64 warnings in 18.41s ======
       For full logs, run:
         nix log /nix/store/y1v6kjn5mab0bfkx1d37hlpigrbjgwra-python3.13-cattrs-23.1.2.drv
error: Cannot build '/nix/store/l3yl2w9z8l7gajvmrcb768vravw1d4s3-python3.13-bentoml-1.4.29.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c0wfsxyphdcwxxm72ncn83qs2y82xks7-python3.13-bentoml-1.4.29-dist
         /nix/store/r4zy3s4f0ck6rdqpqikls69kw1z6p9iz-python3.13-bentoml-1.4.29
error: Cannot build '/nix/store/686qk0s88b3h47mmqz2mxh601908k28h-openllm-0.6.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kf9qqjx3sb3hy3fcs25yixc31x7xsdc1-openllm-0.6.10
         /nix/store/zpcas6sfhpwp8d8y37cc4ly2hzzm59fl-openllm-0.6.10-dist

```
even though these build fine:
```
 nix build .#python313Packages.cattrs

 nix build .#python313Packages.bentoml
````

@happysalada  @natsukium
