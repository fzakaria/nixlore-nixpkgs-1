From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice{-cn}: 11.1.0.11711 -> 11.1.0.11719
Date: Sun, 25 Feb 2024 22:31:20 +0000
Message-ID: <291081.r1899765106@nixpkgs.nixlore.dev>
In-Reply-To: <291081@nixpkgs.nixlore.dev>
References: <291081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291081#pullrequestreview-1899765106
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 291081` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- wpsoffice
- wpsoffice-cn

FYI, there seems to be some missing patching
```
$ fd --no-ignore --hidden -L . result*/ --type x -x bash -c "env -i ldd '{}' | grep 'not found' && echo '{}'" |& grep -v 'not a dynamic executable'
	libkappessframework.so => not found
results/wpsoffice/opt/kingsoft/wps-office/office6/addons/pdfbatchcompression/libpdfbatchcompressionapp.so
	libQtCore.so.4 => not found
	libQtNetwork.so.4 => not found
	libQtXml.so.4 => not found
results/wpsoffice/opt/kingsoft/wps-office/office6/librpcwppapi.so
	libQtCore.so.4 => not found
	libQtNetwork.so.4 => not found
	libQtXml.so.4 => not found
results/wpsoffice/opt/kingsoft/wps-office/office6/librpcetapi.so
	libQtCore.so.4 => not found
	libQtNetwork.so.4 => not found
	libQtXml.so.4 => not found
results/wpsoffice-cn/opt/kingsoft/wps-office/office6/librpcetapi.so
	libkappessframework.so => not found
results/wpsoffice-cn/opt/kingsoft/wps-office/office6/addons/pdfbatchcompression/libpdfbatchcompressionapp.so
	libQtCore.so.4 => not found
	libQtNetwork.so.4 => not found
	libQtXml.so.4 => not found
results/wpsoffice-cn/opt/kingsoft/wps-office/office6/librpcwppapi.so
	libQtCore.so.4 => not found
	libQtNetwork.so.4 => not found
	libQtXml.so.4 => not found
results/wpsoffice-cn/opt/kingsoft/wps-office/office6/librpcwpsapi.so
	libQtCore.so.4 => not found
	libQtNetwork.so.4 => not found
	libQtXml.so.4 => not found
results/wpsoffice/opt/kingsoft/wps-office/office6/librpcwpsapi.so
```
This is not blocking the bump (unless a maintainer thinks it should!), but i'd love for a follow-up PR to look into this

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
