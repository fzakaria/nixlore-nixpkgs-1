From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sftpgo: 2.6.0 is effectively unfree
Date: Mon, 27 May 2024 17:57:29 +0000
Message-ID: <315154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315154
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
SFTPGo introduced new UI in 2.6.0 (bumped in #312005), which uses an unfree theme. The license terms make SFTPGo derivative works disallowed, unless the new Web UI is replaced. The new UI was introduced in [`9322701615e15bb39b33861e9c838f35daa6de9f`](https://github.com/drakkan/sftpgo/commit/9322701615e15bb39b33861e9c838f35daa6de9f). The following is present in the HTML source code:
```html
<!--
Copyright (C) 2023 Nicola Murino

This WebUI uses the KeenThemes Mega Bundle, a proprietary theme:

https://keenthemes.com/products/templates-mega-bundle

KeenThemes HTML/CSS/JS components are allowed for use only within the
SFTPGo product and restricted to be used in a resealable HTML template
that can compete with KeenThemes products anyhow.

This WebUI is allowed for use only within the SFTPGo product and
therefore cannot be used in derivative works/products without an
explicit grant from the SFTPGo Team (support@sftpgo.com).
-->
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install SFTPGo
2. Change the source code in any way, creating a derivative work
3. Be in violation of the license

### Expected behavior
SFTPGo refuses to install unless unfree software is allowed.

### Screenshots
n/a

### Additional context
From the [SFTPGo compliance page](https://sftpgo.com/compliance.html):

> If you modify SFTPGo's source code and are therefore creating a derivative work:
>
> 1. ...
> 2. ...
> 3. You cannot use the UI theme based on KeenThemes because it is based on a proprietary theme that we purchased and the WebAdmin and WebClient components created using this theme can only be used only within SFTPGo and not in derivative works. You must develop and maintain your own UI components or adapt the WebAdmin/WebClient included in SFTPGo up to version 2.5.6.

A pull request that resolves this issue will be available soon. I would be appreciative if it is eligible to be backported into the stable branch, as this could be a potential license compliance issue for the end-user.

### Notify maintainers
@yayayayaka @thenonameguy

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315154
