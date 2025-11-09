From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.3
Date: Sun, 09 Nov 2025 13:44:10 +0000
Message-ID: <421911.r3440002423@nixpkgs.nixlore.dev>
In-Reply-To: <421911@nixpkgs.nixlore.dev>
References: <421911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421911#pullrequestreview-3440002423
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~When trying to engrave https://lilypond.org/ly-examples/bach-bwv610.ly I get internal error about missing `PyQt6.QtPdf` module.~ Sorry, I missed that you mentioned https://github.com/NixOS/nixpkgs/pull/397111 in the description.

Full error log
```
Traceback (most recent call last):
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/job/__init__.py", line 341, in _finished
    self._bye(success)
    ~~~~~~~~~^^^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/job/__init__.py", line 358, in _bye
    self.done(success)
    ~~~~~~~~~^^^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/signals.py", line 191, in emit
    l.call(args, kwargs)
    ~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/signals.py", line 309, in call
    return self.func(obj, *args[self.argslice], **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/job/manager.py", line 67, in _finished
    app.jobFinished(self.document(), self._job, success)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/signals.py", line 191, in emit
    l.call(args, kwargs)
    ~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/signals.py", line 321, in call
    return self.func(*args[self.argslice], **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/musicview/documents.py", line 41, in _on_job_finished
    if group(document).update():
       ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/musicview/documents.py", line 96, in update
    doc = pagedview.loadPdf(filename)
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/pagedview.py", line 259, in loadPdf
    return qpageview.loadPdf(filename, getRenderer("pdf"))
                                       ~~~~~~~~~~~^^^^^^^
  File "/nix/store/3izw25ik8khickvkfrl1wvda80hskn74-frescobaldi-4.0.3/lib/python3.13/site-packages/frescobaldi/pagedview.py", line 240, in getRenderer
    import qpageview.pdf
  File "/nix/store/ihfbcfxayfhh9zrc12nc71z30ii6m7jx-python3.13-qpageview-1.0.1/lib/python3.13/site-packages/qpageview/pdf.py", line 34, in <module>
    from PyQt6.QtPdf import QPdfDocument, QPdfDocumentRenderOptions, QPdfLinkModel
ModuleNotFoundError: No module named 'PyQt6.QtPdf'
```
