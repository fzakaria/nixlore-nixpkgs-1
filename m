From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pantum-driver
Date: Wed, 19 Jun 2024 16:23:32 +0000
Message-ID: <319347.c2179081946@nixpkgs.nixlore.dev>
In-Reply-To: <319347@nixpkgs.nixlore.dev>
References: <319347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319347#issuecomment-2179081946
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `curlOpts` can be used to pass the necessary options.

I tried progressively removing headers until the download fails and found that the acw_sc__v2 cookie is the only one that mattered. Some quick searching revealed that it is related to a web application firewall that attempts to block crawlers. More details here: https://github.com/WangYihang/acw-sc-v2-py

Given that fetchurl (and hence fetchzip) will not be able to pull off such a complex bypass mechanism the solution I've opted for is to point the src URL at the following .ru domain that does not do the checks. https://drivers.pantum.ru/userfiles/files/download/drive/2013/0619/Pantum%20Ubuntu%20Driver%20V1_1_106(1).zip

md5 and sha256 hashes match the browser downloaded versions.
0f4dd5486590cc1a0cd8b28bdfe8bc84
21f97310cda4aaa32a390599e44bbdd3a7446bce61f8d1519a847bcbb58f5fb4

Can someone confirm if this URL works for them?
