From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: bind ca-bundle to validate url on provisioning
Date: Tue, 20 May 2025 20:44:08 +0000
Message-ID: <409184.c2895786931@nixpkgs.nixlore.dev>
In-Reply-To: <409184@nixpkgs.nixlore.dev>
References: <409184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409184#issuecomment-2895786931
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a crude approach due to curl being compiled with a static searchpath. Alternative would be:
- add curl argument --cacert ${security.pki.caBundle} to provision script (see postStartScript) 
- configure service unit environment with CURL_CA_BUNDLE = ${security.pki.caBundle}
