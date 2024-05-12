From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 24.0.3 -> 24.0.4
Date: Sun, 12 May 2024 11:34:15 +0000
Message-ID: <311036.c2106215963@nixpkgs.nixlore.dev>
In-Reply-To: <311036@nixpkgs.nixlore.dev>
References: <311036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311036#issuecomment-2106215963
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the NixOS tests and one of the tests failed for me:
```
(finished: must succeed: /nix/store/nr8j20n4ldgar0npki50513a56h2zhfc-openjdk-21+35/bin/keytool -import -alias snakeoil -file /nix/store/l8j5636skwgpvmqxclq6bcijqi9g4za9-ca.cert.pem -storepass aaaaaa -keystore cacert.jks -noprompt, in 1.71 seconds)
keycloak: must succeed: KC_OPTS='-Djavax.net.ssl.trustStore=cacert.jks -Djavax.net.ssl.trustStorePassword=aaaaaa' kcadm.sh config credentials --server 'https://acme.test' --realm master --user admin --password "$(</nix/store/pspvgw7apfiv6w0rx9d7ys9xx9xfb0cg-admin-password)"
keycloak # Logging into https://acme.test as user admin of realm master
keycloak # Failed to send request - Remote host terminated the handshake
```
but that test failed for me also before. I applied this update on my instance and it works.
