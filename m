From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh PasswordAuthentication should default to "false"
Date: Tue, 09 Jan 2024 18:07:16 +0000
Message-ID: <279808.c1883543250@nixpkgs.nixlore.dev>
In-Reply-To: <279808@nixpkgs.nixlore.dev>
References: <279808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279808#issuecomment-1883543250
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't happen.

- You need external configuration (generated keys, material for the public key..) before you can make use of key based auth. Defaulting `PasswordAuthentication` to false  would lead to confusion for end users who haven't even heard of key based authentication (let alone configured it).
- It would also break countless existing deployed configurations. Potentially blocking people from accessing their machines completely.
