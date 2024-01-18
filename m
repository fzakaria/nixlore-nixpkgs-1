From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Thu, 18 Jan 2024 09:33:34 +0000
Message-ID: <281213.c1898115852@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1898115852
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My original intention was just to quickly restore what worked before.

But I did some research and the requirements are now reduced to the minimum, based on

setup.py of azure-mgmt-servicefabric v1.0.0:
https://github.com/Azure/azure-sdk-for-python/blob/19e35d6472e40ca8974420a4024d7cf34160e25a/sdk/servicefabric/azure-mgmt-servicefabric/setup.py#L80-L82

setup.py of azure-mgmt-imagebuilder v1.2.0:
https://github.com/Azure/azure-sdk-for-python/blob/8a8673b5fdb3952cc3f50be2e500a1b77b72f120/sdk/compute/azure-mgmt-imagebuilder/setup.py#L73-L76C55

setup.py of azure-mgmt-batch v17.0.0:
https://github.com/Azure/azure-sdk-for-python/blob/9f156e77f161b7f95d1e7c78a8359f6a994046b5/sdk/batch/azure-mgmt-batch/setup.py#L72-L75
