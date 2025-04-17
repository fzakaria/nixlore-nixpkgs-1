From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.0
Date: Thu, 17 Apr 2025 18:38:21 +0000
Message-ID: <395139.c2813750635@nixpkgs.nixlore.dev>
In-Reply-To: <395139@nixpkgs.nixlore.dev>
References: <395139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395139#issuecomment-2813750635
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a further error when opening some sections of the preferences:

```
Traceback (most recent call last):
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/page.py", line 49, in load
    doc, attrs = read.document(name)
                 ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/read.py", line 57, in document
    with open(filename, 'rb') as f:
         ^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/prefs_lilydoc.md'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/preferences/__init__.py", line 163, in slotCurrentItemChanged
    item.activate()
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/preferences/__init__.py", line 181, in activate
    w = self._widget = self.widget(dlg)
                       ^^^^^^^^^^^^^^^^
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/preferences/__init__.py", line 263, in widget
    return documentation.Documentation(dlg)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/preferences/documentation.py", line 48, in __init__
    layout.addWidget(Paths(self))
                     ^^^^^^^^^^^
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/preferences/documentation.py", line 64, in __init__
    app.translateUI(self)
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/app.py", line 202, in translateUI
    obj.translateUI()
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/preferences/documentation.py", line 70, in translateUI
    self.paths.setWhatsThis(userguide.html("prefs_lilydoc"))
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/__init__.py", line 68, in html
    return page.Page(name).body()
           ^^^^^^^^^^^^^^^
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/page.py", line 43, in __init__
    self.load(name)
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/page.py", line 51, in load
    doc, attrs = read.document('404')
                 ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/read.py", line 57, in document
    with open(filename, 'rb') as f:
         ^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/l432zgy749bsfqimqqgfc4ibaj1vkn9w-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/userguide/404.md'
```
