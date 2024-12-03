From: "mentalblock" <mentalblock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui and NLTK problems
Date: Tue, 03 Dec 2024 21:36:42 +0000
Message-ID: <361566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361566
X-GitHub-Login: mentalblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Attempting to upload an epub document for RAG causes multiple errors regarding NLTK. The following errors are present:

1. A temporary directory is needed for the NLTK library to function.
2. After the above issue is resolved (see below), the NLTK tokenizer `punkt_tab` is not available

logs:
```
Dec 03 14:41:03 shonuff open-webui[97083]: INFO  [open_webui.apps.webui.routers.files] file.content_type: application/epub+zip
Dec 03 14:41:25 shonuff open-webui[97083]: ERROR [open_webui.apps.retrieval.main] [Errno 30] Read-only file system: '/nltk_data'
Dec 03 14:41:25 shonuff open-webui[97083]: Traceback (most recent call last):
Dec 03 14:41:25 shonuff open-webui[97083]:   File "/nix/store/zakikqrx0kr5yqy58q0bsl2xh1ds13lm-open-webui-0.4.7/lib/python3.12/site-packages/open_webui/apps/retrieval/main.py", line 960, in process_file
Dec 03 14:41:25 shonuff open-webui[97083]:     docs = loader.load(
Dec 03 14:41:25 shonuff open-webui[97083]:            ^^^^^^^^^^^^
Dec 03 14:41:25 shonuff open-webui[97083]:   File "/nix/store/zakikqrx0kr5yqy58q0bsl2xh1ds13lm-open-webui-0.4.7/lib/python3.12/site-packages/open_webui/apps/retrieval/loaders/main.py", line 125, in load
Dec 03 14:41:25 shonuff open-webui[97083]:     docs = loader.load()
Dec 03 14:41:25 shonuff open-webui[97083]:            ^^^^^^^^^^^^^
```
This is resolved by setting the NLTK_DATA variable. See https://www.nltk.org/data.html#command-line-installation. I set it temporarily like so:
```
      NLTK_DATA = "${config.services.open-webui.stateDir}";
```
The second error from not having the `punkt_tab` tokenizer:
```
Dec 03 15:09:20 shonuff open-webui[104973]: INFO  [open_webui.apps.webui.routers.files] file.content_type: application/epub+zip
Dec 03 15:09:42 shonuff open-webui[104973]: ERROR [open_webui.apps.retrieval.main]
Dec 03 15:09:42 shonuff open-webui[104973]: **********************************************************************
Dec 03 15:09:42 shonuff open-webui[104973]:   Resource punkt_tab not found.
Dec 03 15:09:42 shonuff open-webui[104973]:   Please use the NLTK Downloader to obtain the resource:
Dec 03 15:09:42 shonuff open-webui[104973]:   >>> import nltk
Dec 03 15:09:42 shonuff open-webui[104973]:   >>> nltk.download('punkt_tab')
Dec 03 15:09:42 shonuff open-webui[104973]:
Dec 03 15:09:42 shonuff open-webui[104973]:   For more information see: https://www.nltk.org/data.html
Dec 03 15:09:42 shonuff open-webui[104973]:   Attempted to load tokenizers/punkt_tab/english/
Dec 03 15:09:42 shonuff open-webui[104973]:   Searched in:
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/var/lib/open-webui'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/nltk_data'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/nltk_data'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/share/nltk_data'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/nltk_data'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/usr/share/nltk_data'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/usr/local/share/nltk_data'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/usr/lib/nltk_data'
Dec 03 15:09:42 shonuff open-webui[104973]:     - '/usr/local/lib/nltk_data'
```
I suppose the `punkt_tab` tokenizer can be added somehow by https://github.com/NixOS/nixpkgs/blob/6bd90758e1fdbbdc240d3cde2d65024f2ef79461/pkgs/tools/text/nltk-data/default.nix#L46 but I am not sure how to go about it.

## Steps To Reproduce

Steps to reproduce the behavior:

Steps to reproduce the behavior:

1. When starting a new chat, hit the + icon and upload an epub.

or

1. Create a new knowledge base in the Workspace and upload an epub.

## Expected behavior

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@shivaraj-bh
@drupol

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361566
