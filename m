From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaw: unbreak on GCC 14
Date: Tue, 01 Apr 2025 19:35:55 +0000
Message-ID: <394438.c2770497547@nixpkgs.nixlore.dev>
In-Reply-To: <394438@nixpkgs.nixlore.dev>
References: <394438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394438#issuecomment-2770497547
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed-output derivation. You specify the hash of the build result, and get internet access at build time. Examples would be fetchFromGitHub, fetchurl, ...

The download link posted above only works by HTTP POST request, which I don't think is supported by our fetchers. So we need to define something like this:
```
runCommand "gaw3-20250128.tar.gz" {
  nativeBuildInputs = [ curl ];
  outputHash = "";
}
''
  curl -O "gaw3-20250128.tar.gz" 'https://www.rvq.fr/php/ndl.php' -X POST -H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:136.0) Gecko/20100101 Firefox/136.0' -H 'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8' -H 'Accept-Language: de,en;q=0.5' -H 'Accept-Encoding: gzip, deflate, br, zstd' -H 'Referer: https://www.rvq.fr/php/ndl.php?id=gaw.?-' -H 'Content-Type: multipart/form-data; boundary=----geckoformboundary4495d4a5fb0735d57e93e2147aa3be09' -H 'Origin: https://www.rvq.fr' -H 'DNT: 1' -H 'Connection: keep-alive' -H 'Upgrade-Insecure-Requests: 1' -H 'Sec-Fetch-Dest: document' -H 'Sec-Fetch-Mode: navigate' -H 'Sec-Fetch-Site: same-origin' -H 'Sec-Fetch-User: ?1' -H 'Priority: u=0, i' -H 'TE: trailers' --data-binary $'------geckoformboundary4495d4a5fb0735d57e93e2147aa3be09\r\nContent-Disposition: form-data; name="ident"\r\n\r\nMTc0MzUzOTYwOCBnYXczLTIwMjUwMTI4LnRhci5neiAyMA==\r\n------geckoformboundary4495d4a5fb0735d57e93e2147aa3be09\r\nContent-Disposition: form-data; name="ip"\r\n\r\n2001:16b8:cba9:1600:975:8570:b7e1:d314\r\n------geckoformboundary4495d4a5fb0735d57e93e2147aa3be09--\r\n'
''
```
