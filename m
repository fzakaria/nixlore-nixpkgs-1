From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi - predicted wheel urls return error 404 and pypi.org resets connection
Date: Thu, 27 Nov 2025 13:55:39 +0000
Message-ID: <344218.c3585998749@nixpkgs.nixlore.dev>
In-Reply-To: <344218@nixpkgs.nixlore.dev>
References: <344218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344218#issuecomment-3585998749
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similarly, I was trying to get https://pypi.org/project/azure-cognitiveservices-speech

Here the download url on the web page is https://files.pythonhosted.org/packages/6b/d6/b8f55421b8cb40b478f4fb793c52b1bb0ed794263a5475ae2a6490a4cd53/azure_cognitiveservices_speech-1.47.0-py3-none-manylinux1_x86_64.whl 

pip manages to find it, but I wasn't able to find an url that worked with fetchPypi's computeWheelUrl method, the above definitely doesn't fit         `"https://files.pythonhosted.org/packages/${dist}/${builtins.substring 0 1 pname}/${pname}/${pname}-${version}-${python}-${abi}-${platform}.whl";`
