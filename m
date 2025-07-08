From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-ing-diba: Do not propagate build inputs
Date: Tue, 08 Jul 2025 08:29:34 +0000
Message-ID: <423410.c3047891135@nixpkgs.nixlore.dev>
In-Reply-To: <423410@nixpkgs.nixlore.dev>
References: <423410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423410#issuecomment-3047891135
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently try to check... but the python fails for me:
```
Traceback (most recent call last):
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/identify.py", line 63, in find_imports
    matched = importer.identify(file)
              ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3iyd1qpj451lgrwm0zbf7r0bbcs9rnj1-beancount-ing-diba-1.1.0/lib/python3.12/site-packages/beancount_ing/ec.py", line 67, in identify
    with open(filepath, encoding=self.file_encoding) as fd:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: expected str, bytes or os.PathLike object, not _FileMemo

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/bin/.bean-extract-wrapped", line 9, in <module>
    sys.exit(extract_main())
             ^^^^^^^^^^^^^^
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/scripts_utils.py", line 36, in extract_main
    return trampoline_to_ingest(extract)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/scripts_utils.py", line 198, in trampoline_to_ingest
    return run_import_script_and_ingest(parser)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/scripts_utils.py", line 246, in run_import_script_and_ingest
    return ingest(importers_list)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/scripts_utils.py", line 140, in ingest
    args.command(args, parser, importers_list, abs_downloads, hooks=hooks)
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/extract.py", line 243, in run
    extract(importers_list, files_or_directories, sys.stdout,
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/extract.py", line 177, in extract
    for filename, importers in identify.find_imports(importer_config,
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/86frgdi5azch4r1kwiyzijnaqgd3m557-python3.12-beancount-2.3.6/lib/python3.12/site-packages/beancount/ingest/identify.py", line 68, in find_imports
    importer.name(), exc)
    ^^^^^^^^^^^^^^^
TypeError: 'str' object is not callable
```
