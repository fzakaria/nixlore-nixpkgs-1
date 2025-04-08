From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyqt6: `PyQt6.QtPdf` not available
Date: Tue, 08 Apr 2025 14:24:16 +0000
Message-ID: <397110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397110
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyQt6.QtPdf is not built (and thus cannot be imported by dependents).

The QtPdf sources are in the QtWebEngine repo[1] but for some reason `pyqt6_webengine` doesn't include the sip files for it[2] - pyqt6 does[3]. So, we'd need to add qtwebengine to pyqt6's inputs.

Noticed during work on #395139 

[1]: https://wiki.qt.io/QtPDF_Build_Instructions
[2]: https://files.pythonhosted.org/packages/8f/1a/9971af004a7e859347702f816fb71ecd67c3e32b2f0ae8daf1c1ded99f62/pyqt6_webengine-6.9.0.tar.gz
[3]: https://files.pythonhosted.org/packages/32/de/102e8e66149085acf38bbf01df572a2cd53259bcd99b7d8ecef0d6b36172/pyqt6-6.9.0.tar.gz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397110
