From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: add impureFontDirectories argument
Date: Tue, 02 Jan 2024 17:32:21 +0000
Message-ID: <270245.c1874330445@nixpkgs.nixlore.dev>
In-Reply-To: <270245@nixpkgs.nixlore.dev>
References: <270245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270245#issuecomment-1874330445
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build my system with this but this seemed to break `python3Packages.afdko` tests:
```
       > =================================== FAILURES ===================================
       > ____________________________ test_alt_missing_glyph ____________________________
       >
       >     def test_alt_missing_glyph():
       >         """
       >         Test case where alt layer has a glyph that default layer doesn't.
       >         """
       >         msg = (b"tx: (ufr) Warning: glyph 'B' is in the processed layer"
       >                b" but not in the default layer.")
       >         input_path = get_input_path("alt-missing-glif.ufo")
       >         expected_path = get_expected_path("alt-missing-glif.pfb")
       >         output_path = get_temp_file_path()
       >         arg = CMD + ['-s', '-e', '-a', '-o', 't1', '-f',
       >                      input_path, output_path]
       >         stderr_path = runner(arg)
       >         with open(stderr_path, 'rb') as f:
       >             output = f.read()
       >         assert msg in output
       >         expected_path = generate_ps_dump(expected_path)
       >         output_path = generate_ps_dump(output_path)
       > >       assert differ([expected_path, output_path])
       > E       AssertionError: assert False
       > E        +  where False = differ(['/build/tmpusw58r5m', '/build/tmpsljp2yvh'])
       >
       > tests/tx_test.py:1680: AssertionError
       > ----------------------------- Captured stdout call -----------------------------
       > --- /build/tmpusw58r5m
       > +++ /build/tmpsljp2yvh
       > @@ -3,3 +3,3 @@
       >  %ADOt1write: (1.0.35)
       > -%%Copyright: Copyright 2023 Adobe System Incorporated. All rights reserved.
       > +%%Copyright: Copyright 2024 Adobe System Incorporated. All rights reserved.
       >  %%BeginResource: font Exercise1-Regular
```
