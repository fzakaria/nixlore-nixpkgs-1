From: "cedric-lamalle" <cedric-lamalle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Tue, 25 Mar 2025 14:45:17 +0000
Message-ID: <392841.c2751511711@nixpkgs.nixlore.dev>
In-Reply-To: <392841@nixpkgs.nixlore.dev>
References: <392841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392841#issuecomment-2751511711
X-GitHub-Login: cedric-lamalle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the download url now returns a 301 redirecting to the broadcom support site (`location:` https://support.broadcom.com):
```
curl -v https://softwareupdate.vmware.com/cds/vmw-desktop/ws/17.6.1/24319023/linux/core/VMware-Workstation-17.6.1-24319023.x86_64.bundle.tar
* Host softwareupdate.vmware.com:443 was resolved.
* IPv6: 2a06:98c1:58::a5, 2606:4700:7::a5
* IPv4: 172.66.0.165, 162.159.140.167
*   Trying [2a06:98c1:58::a5]:443...
* Immediate connect fail for 2a06:98c1:58::a5: Network is unreachable
*   Trying [2606:4700:7::a5]:443...
* Immediate connect fail for 2606:4700:7::a5: Network is unreachable
*   Trying 172.66.0.165:443...
* ALPN: curl offers h2,http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.3 (IN), TLS change cipher, Change cipher spec (1):
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
* TLSv1.3 (IN), TLS handshake, Certificate (11):
* TLSv1.3 (IN), TLS handshake, CERT verify (15):
* TLSv1.3 (IN), TLS handshake, Finished (20):
* TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.3 (OUT), TLS handshake, Finished (20):
* SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384 / x25519 / RSASSA-PSS
* ALPN: server accepted h2
* Server certificate:
*  subject: C=US; ST=California; L=Palo Alto; O=Broadcom Inc.; CN=softwareupdate.vmware.com
*  start date: May 27 00:00:00 2024 GMT
*  expire date: May 28 23:59:59 2025 GMT
*  subjectAltName: host "softwareupdate.vmware.com" matched cert's "softwareupdate.vmware.com"
*  issuer: C=US; O=DigiCert Inc; CN=DigiCert TLS RSA SHA256 2020 CA1
*  SSL certificate verify ok.
*   Certificate level 0: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
*   Certificate level 1: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
*   Certificate level 2: Public key type RSA (2048/112 Bits/secBits), signed using sha1WithRSAEncryption
* Connected to softwareupdate.vmware.com (172.66.0.165) port 443
* using HTTP/2
* [HTTP/2] [1] OPENED stream for https://softwareupdate.vmware.com/cds/vmw-desktop/ws/17.6.1/24319023/linux/core/VMware-Workstation-17.6.1-24319023.x86_64.bundle.tar
* [HTTP/2] [1] [:method: GET]
* [HTTP/2] [1] [:scheme: https]
* [HTTP/2] [1] [:authority: softwareupdate.vmware.com]
* [HTTP/2] [1] [:path: /cds/vmw-desktop/ws/17.6.1/24319023/linux/core/VMware-Workstation-17.6.1-24319023.x86_64.bundle.tar]
* [HTTP/2] [1] [user-agent: curl/8.12.1]
* [HTTP/2] [1] [accept: */*]
> GET /cds/vmw-desktop/ws/17.6.1/24319023/linux/core/VMware-Workstation-17.6.1-24319023.x86_64.bundle.tar HTTP/2
> Host: softwareupdate.vmware.com
> User-Agent: curl/8.12.1
> Accept: */*
> 
* Request completely sent off
* TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
* TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
< HTTP/2 301 
< date: Tue, 25 Mar 2025 14:41:55 GMT
< content-type: text/html
< content-length: 167
< location: https://support.broadcom.com
< cache-control: max-age=3600
< expires: Tue, 25 Mar 2025 15:41:55 GMT
< strict-transport-security: max-age=31536000; includeSubDomains
< content-security-policy: *
< expect-ct: enforce, max-age=300
< x-content-type-options: nosniff
< x-frame-options: SAMEORIGIN
< x-xss-protection: 1; mode=block
< server: cloudflare
< cf-ray: 925f2c03daff64d5-GIG
< 
<html>
<head><title>301 Moved Permanently</title></head>
<body>
<center><h1>301 Moved Permanently</h1></center>
<hr><center>cloudflare</center>
</body>
</html>
* Connection #0 to host softwareupdate.vmware.com left intact
```
