From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix build failure
Date: Sun, 29 Oct 2023 00:42:26 +0000
Message-ID: <263637.c1783954886@nixpkgs.nixlore.dev>
In-Reply-To: <263637@nixpkgs.nixlore.dev>
References: <263637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263637#issuecomment-1783954886
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium
It's all good to me, it works, I won't be writing more checks for now (only wanted to run nixpkgs-review on it, but it's been done).

@mdarocha I was wondering if specific Azure CLI extensions are usable but these are not installed by default with the azure-cli package, **this is out of the scope of this PR**.

Maybe those extensions must be packaged at some point (https://github.com/Azure/azure-cli-extensions) and a flag must expose them, once that's done, I may add tests for these (I should open an issue to track the support of those).

 Debug output of the az extension add --name bastion
<pre>
cli.azure.cli.core.extension.operations: Extension source is url? True
cli.azure.cli.core.extension.operations: Downloading https://azcliprod.blob.core.windows.net/cli-extensions/bastion-0.2.5-py3-none-any.whl to /run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl
urllib3.connectionpool: Starting new HTTPS connection (1): azcliprod.blob.core.windows.net:443
urllib3.connectionpool: https://azcliprod.blob.core.windows.net:443 "GET /cli-extensions/bastion-0.2.5-py3-none-any.whl HTTP/1.1" 200 35827
cli.azure.cli.core.extension.operations: Downloaded to /run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl
cli.azure.cli.core.extension.operations: Validating the extension /run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl
cli.azure.cli.core.extension.operations: Checksum of /run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl is OK
cli.azure.cli.core.extension.operations: Validation successful on /run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl
cli.azure.cli.core.extension.operations: Linux distro check: Reading from: /etc/apt/sources.list.d/azure-cli.list
cli.azure.cli.core.extension.operations: Linux distro check: An error occurred while checking linux distribution version source list consistency.
cli.azure.cli.core.extension.operations: [Errno 2] No such file or directory: '/etc/apt/sources.list.d/azure-cli.list'
cli.azure.cli.core.extension.operations: Executing pip with args: ['install', '--target', '/home/akechi/.azure/cliextensions/bastion', '/run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl']
cli.azure.cli.core.extension.operations: Running: ['/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.11', '-m', 'pip', 'install', '--target', '/home/akechi/.azure/cliextensions/bastion', '/run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl', '-vv', '--disable-pip-version-check', '--no-cache-dir']
cli.azure.cli.core.extension.operations: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.11: No module named pip

cli.azure.cli.core.extension.operations: Command '['/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.11', '-m', 'pip', 'install', '--target', '/home/akechi/.azure/cliextensions/bastion', '/run/user/1003/tmpwe9p6shh/bastion-0.2.5-py3-none-any.whl', '-vv', '--disable-pip-version-check', '--no-cache-dir']' returned non-zero exit status 1.
cli.azure.cli.core.extension.operations: Pip failed so deleting anything we might have installed at /home/akechi/.azure/cliextensions/bastion
cli.azure.cli.core.azclierror: Traceback (most recent call last):
....
</pre>

They don't work as of right now/cannot be installed/upgraded as they're installed outside the /nix/store I believe (in $HOME/.azure/cliextensions), not sure of the way forward to fix this.
