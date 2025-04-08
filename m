From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.0
Date: Tue, 08 Apr 2025 10:48:33 +0000
Message-ID: <395139.r2749533999@nixpkgs.nixlore.dev>
In-Reply-To: <395139@nixpkgs.nixlore.dev>
References: <395139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395139#pullrequestreview-2749533999
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When trying to engrave a file, I get an error which looks like a packaging problem to me:
Python error message
```
Traceback (most recent call last):
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/job/__init__.py", line 341, in _finished
    self._bye(success)
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/job/__init__.py", line 358, in _bye
    self.done(success)
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/signals.py", line 191, in emit
    l.call(args, kwargs)
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/signals.py", line 308, in call
    return self.func(obj, *args[self.argslice], **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/job/manager.py", line 67, in _finished
    app.jobFinished(self.document(), self._job, success)
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/signals.py", line 191, in emit
    l.call(args, kwargs)
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/signals.py", line 317, in call
    return self.func(*args[self.argslice], **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/musicview/documents.py", line 41, in _on_job_finished
    if group(document).update():
       ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/musicview/documents.py", line 96, in update
    doc = pagedview.loadPdf(filename)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/pagedview.py", line 259, in loadPdf
    return qpageview.loadPdf(filename, getRenderer("pdf"))
                                       ^^^^^^^^^^^^^^^^^^
  File "/nix/store/cbjwn1qwav6pbpy9jvscfpcvcdqjrmcw-frescobaldi-4.0.0/lib/python3.12/site-packages/frescobaldi/pagedview.py", line 240, in getRenderer
    import qpageview.pdf
  File "/nix/store/mq36i64rj3yaqksbak7hyljws544y6p6-python3.12-qpageview-1.0.0/lib/python3.12/site-packages/qpageview/pdf.py", line 34, in <module>
    from PyQt6.QtPdf import QPdfDocument, QPdfDocumentRenderOptions, QPdfLinkModel
ModuleNotFoundError: No module named 'PyQt6.QtPdf'
```
