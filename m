From: "66Leo66" <66Leo66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice: bold text rendering issue due to incompatiblility with newer freetype
Date: Fri, 19 Jan 2024 15:08:59 +0000
Message-ID: <279314.c1900595318@nixpkgs.nixlore.dev>
In-Reply-To: <279314@nixpkgs.nixlore.dev>
References: <279314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279314#issuecomment-1900595318
X-GitHub-Login: 66Leo66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wineee Unrelated the the original issue, I'm having trouble building the wps package due to HTTP 403 Forbidden when WPS package was being fetched. Their official website still works though. I did some quick test and it seems that they have some referrer restriction?

Here's AUR's fix landed yesterday: https://aur.archlinux.org/cgit/aur.git/commit/?h=wps-office-cn&id=b0863db4c9a3acea861f50d70c48ef6762f9c0d5
```console
# With referred: working
❯ curl https://wps-linux-personal.wpscdn.cn/wps/download/ep/Linux2019/11711/wps-office_11.1.0.11711_amd64.deb -e https://linux.wps.cn
Warning: Binary output can mess up your terminal. Use "--output -" to tell
Warning: curl to output it to your terminal anyway, or consider "--output
Warning: <FILE>" to save to a file.

# W/o referrer: 403
❯ curl https://wps-linux-personal.wpscdn.cn/wps/download/ep/Linux2019/11711/wps-office_11.1.0.11711_amd64.deb
<html>
<head><title>403 Forbidden</title></head>
<body bgcolor="white">
<center><h1>403 Forbidden</h1></center>
<hr><center>kngx/1.10.2</center>
</body>
</html>
```
