From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchedMavenDeps: support proxy and custom cacerts
Date: Wed, 20 Aug 2025 20:58:31 +0000
Message-ID: <420608.c3208070178@nixpkgs.nixlore.dev>
In-Reply-To: <420608@nixpkgs.nixlore.dev>
References: <420608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420608#issuecomment-3208070178
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this PR has broken my ability to build docker images using `maven.buildMavenPackage` due to CA certificates not being trusted (by the CA bundle failing to import correctly).

**Broken**: Branch including this PR: https://github.com/deftdawg/nixpkgs/tree/openjdk21-CVE-2025-30749

**Uneffected**: Branch based on commit prior to this PR: https://github.com/deftdawg/nixpkgs/tree/preFetchedMaven-with-JDK-CVE-Fix

Being on MacOS, I'm required to build docker containers for validation inside a Docker container (`docker run -v /var/run/docker.sock:/var/run/docker.sock -v $PWD:/root -w /root -it --name maven-builder nixos/nix sh -c "nix-build -A dockerImage"`)

When I do that on a nixpkgs that contains this PR, the build fails to download files from our artifactory repo (has valid cert trusted by the ca bundle)

When `mvnParameters = "--debug";` is enabled we see the following:
```
[FATAL] Non-resolvable parent POM for com.test:testproject:1.2.3: 
 The following artifacts could not be resolved: org.springframework.boot:spring-boot-starter-parent:pom:3.5.4 (absent): 
  Could not transfer artifact org.springframework.boot:spring-boot-starter-parent:pom:3.5.4 from/to test-virtual (https://m2.test.com/artifactory/test-virtual/): 
    PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: 
      unable to find valid certification path to requested target ...
```
It appears as though the buildMavenPackage attempts to import the system's CA certificates (the certificate shown is the first one in the system CA-bundle), however it either fails to do so or fails to apply the change to the JVM parameters...

This was discovered validating #432442

verbose output showing certificate import
```
setting builder env variable 'buildPhase'='runHook preBuild

MAVEN_EXTRA_ARGS=""

# handle proxy
if [[ -n "${HTTP_PROXY-}" ]] || [[ -n "${HTTPS_PROXY-}" ]] || [[ -n "${NO_PROXY-}" ]];then
  mvnSettingsFile="$(mktemp -d)/settings.xml"
  /nix/store/kpfcp7xnda6ym0hdb1mjzf2a0n4ml4qg-write-proxy-settings $mvnSettingsFile
  MAVEN_EXTRA_ARGS="-s=$mvnSettingsFile"
fi

# handle cacert by populating a trust store on the fly
if [[ -n "${NIX_SSL_CERT_FILE-}" ]] && [[ "${NIX_SSL_CERT_FILE-}" != "/no-cert-file.crt" ]];then
  keyStoreFile="$(mktemp -d)/keystore"
  keyStorePwd="$(head -c10 /dev/random | base32)"
  echo y | /nix/store/m997585izg3jzfc85cjn5indxqcj1w9q-openjdk-21.0.8+9/bin/keytool -importcert -file "$NIX_SSL_CERT_FILE" -alias alias -keystore "$keyStoreFile" -storepass "$keyStorePwd"
  MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -Djavax.net.ssl.trustStore=$keyStoreFile -Djavax.net.ssl.trustStorePassword=$keyStorePwd"
fi
mvn $MAVEN_EXTRA_ARGS package -Dmaven.repo.local=$out/.m2  --debug -Djavax.net.ssl.trustStore=/nix/store/dizc1gwzfn1w888c0b4drcbb3bf0ylhw-nss-cacert-3.113.1/etc/ssl/certs/ca-bundle.crt -Djavax.net.ssl.trustStoreType=PEM
runHook postBuild
'
setting builder env variable 'builder'='/nix/store/7z7zi55hb1kck2sm4jx0sbcbwcmajyrh-bash-5.3p0/bin/bash'
setting builder env variable 'cmakeFlags'=''
setting builder env variable 'configureFlags'=''
setting builder env variable 'depsBuildBuild'=''
setting builder env variable 'depsBuildBuildPropagated'=''
setting builder env variable 'depsBuildTarget'=''
setting builder env variable 'depsBuildTargetPropagated'=''
setting builder env variable 'depsHostHost'=''
setting builder env variable 'depsHostHostPropagated'=''
setting builder env variable 'depsTargetTarget'=''
setting builder env variable 'depsTargetTargetPropagated'=''
setting builder env variable 'doCheck'=''
setting builder env variable 'doInstallCheck'=''
setting builder env variable 'dontFixup'='1'
setting builder env variable 'impureEnvVars'='http_proxy https_proxy ftp_proxy all_proxy no_proxy HTTP_PROXY HTTPS_PROXY FTP_PROXY ALL_PROXY NO_PROXY NIX_SSL_CERT_FILE'
setting builder env variable 'installPhase'='runHook preInstall

find $out -type f \( \
  -name \*.lastUpdated \
  -o -name resolver-status.properties \
  -o -name _remote.repositories \) \
  -delete

runHook postInstall
'
setting builder env variable 'mesonFlags'=''
setting builder env variable 'name'='testproject-1.2.3-maven-deps'
setting builder env variable 'nativeBuildInputs'='/nix/store/g0sd7ss6avg19v1ridrfshs9dmh4y98n-maven-3.9.11 /nix/store/dizc1gwzfn1w888c0b4drcbb3bf0ylhw-nss-cacert-3.113.1'
setting builder env variable 'out'='/nix/store/w4ar6ygpd86chxfi60y23pfp2h63rd60-testproject-1.2.3-maven-deps'
setting builder env variable 'outputHash'='sha256-U67Yk6A+UxcHLpMHbJF+ybHWGNPyKMITuQ9xfzQ2Qmc='
setting builder env variable 'outputHashMode'='recursive'
setting builder env variable 'outputs'='out'
setting builder env variable 'patches'=''
setting builder env variable 'propagatedBuildInputs'=''
setting builder env variable 'propagatedNativeBuildInputs'=''
setting builder env variable 'src'='/nix/store/0a1zxjk5s9y48xwp3yhszsv7b3x2qdnv-source'
setting builder env variable 'stdenv'='/nix/store/7kikw5rk313fsd7qx4kh019d14wd491g-stdenv-linux'
setting builder env variable 'strictDeps'=''
setting builder env variable 'system'='aarch64-linux'
building '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv'...
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 81 bytes
Running phase: unpackPhase
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 76 bytes
unpacking source archive /nix/store/0a1zxjk5s9y48xwp3yhszsv7b3x2qdnv-source
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 22 bytes
source root is source
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 79 bytes
Running phase: patchPhase
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 131 bytes
Running phase: updateAutotoolsGnuConfigScriptsPhase
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 87 bytes
Running phase: configurePhase
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 35 bytes
no configure script, doing nothing
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 79 bytes
Running phase: buildPhase
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 505 bytes
Owner: C=ES, O=ACCV, OU=PKIACCV, CN=ACCVRAIZ1
Issuer: C=ES, O=ACCV, OU=PKIACCV, CN=ACCVRAIZ1
Serial number: 5ec3b7a6437fa4e0
Valid from: Thu May 05 09:37:37 UTC 2011 until: Tue Dec 31 09:37:37 UTC 2030
Certificate fingerprints:
         SHA1: 93:05:7A:88:15:C6:4F:CE:88:2F:FA:91:16:52:28:78:BC:53:64:17
         SHA256: 9A:6E:C0:12:E1:A7:DA:9D:BE:34:19:4D:47:8A:D7:C0:DB:18:22:FB:07:1D:F1:29:81:49:6E:D1:04:38:41:13
Signature algorithm name: SHA1withRSA (weak)
Subject Public Key Algorithm: 4096-bit RSA key
Version: 3
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 15 bytes

Extensions: 

waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 274 bytes
#1: ObjectId: 1.3.6.1.5.5.7.1.1 Criticality=false
AuthorityInfoAccess [
  [
   accessMethod: caIssuers
   accessLocation: URIName: http://www.accv.es/fileadmin/Archivos/certificados/raizaccv1.crt
, 
   accessMethod: ocsp
   accessLocation: URIName: http://ocsp.accv.es
]
]

waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 224 bytes
#2: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: D2 87 B4 E3 DF 37 27 93   55 F6 56 EA 81 E5 36 CC  .....7'.U.V...6.
0010: 8C 1E 3F BD                                        ..?.
]
]

waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 270 bytes
#3: ObjectId: 2.5.29.19 Criticality=true
BasicConstraints:[
  CA:true
  PathLen: no limit
]

#4: ObjectId: 2.5.29.31 Criticality=false
CRLDistributionPoints [
  [DistributionPoint:
     [URIName: http://www.accv.es/fileadmin/Archivos/certificados/raizaccv1_der.crl]
]]

waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 2355 bytes
#5: ObjectId: 2.5.29.32 Criticality=false
CertificatePolicies [
  [CertificatePolicyId: [2.5.29.32.0]
[PolicyQualifierInfo: [
  qualifierID: 1.3.6.1.5.5.7.2.2
  qualifier: 0000: 30 82 01 14 1E 82 01 10   00 41 00 75 00 74 00 6F  0........A.u.t.o
0010: 00 72 00 69 00 64 00 61   00 64 00 20 00 64 00 65  .r.i.d.a.d. .d.e
0020: 00 20 00 43 00 65 00 72   00 74 00 69 00 66 00 69  . .C.e.r.t.i.f.i
0030: 00 63 00 61 00 63 00 69   00 F3 00 6E 00 20 00 52  .c.a.c.i...n. .R
0040: 00 61 00 ED 00 7A 00 20   00 64 00 65 00 20 00 6C  .a...z. .d.e. .l
0050: 00 61 00 20 00 41 00 43   00 43 00 56 00 20 00 28  .a. .A.C.C.V. .(
0060: 00 41 00 67 00 65 00 6E   00 63 00 69 00 61 00 20  .A.g.e.n.c.i.a. 
0070: 00 64 00 65 00 20 00 54   00 65 00 63 00 6E 00 6F  .d.e. .T.e.c.n.o
0080: 00 6C 00 6F 00 67 00 ED   00 61 00 20 00 79 00 20  .l.o.g...a. .y. 
0090: 00 43 00 65 00 72 00 74   00 69 00 66 00 69 00 63  .C.e.r.t.i.f.i.c
00A0: 00 61 00 63 00 69 00 F3   00 6E 00 20 00 45 00 6C  .a.c.i...n. .E.l
00B0: 00 65 00 63 00 74 00 72   00 F3 00 6E 00 69 00 63  .e.c.t.r...n.i.c
00C0: 00 61 00 2C 00 20 00 43   00 49 00 46 00 20 00 51  .a.,. .C.I.F. .Q
00D0: 00 34 00 36 00 30 00 31   00 31 00 35 00 36 00 45  .4.6.0.1.1.5.6.E
00E0: 00 29 00 2E 00 20 00 43   00 50 00 53 00 20 00 65  .)... .C.P.S. .e
00F0: 00 6E 00 20 00 68 00 74   00 74 00 70 00 3A 00 2F  .n. .h.t.t.p.:./
0100: 00 2F 00 77 00 77 00 77   00 2E 00 61 00 63 00 63  ./.w.w.w...a.c.c
0110: 00 76 00 2E 00 65 00 73                            .v...e.s

], PolicyQualifierInfo: [
  qualifierID: 1.3.6.1.5.5.7.2.1
  qualifier: 0000: 16 24 68 74 74 70 3A 2F   2F 77 77 77 2E 61 63 63  .$http://www.acc
0010: 76 2E 65 73 2F 6C 65 67   69 73 6C 61 63 69 6F 6E  v.es/legislacion
0020: 5F 63 2E 68 74 6D                                  _c.htm

]]  ]
]

#6: ObjectId: 2.5.29.15 Criticality=true
KeyUsage [
  Key_CertSign
  Crl_Sign
]

#7: ObjectId: 2.5.29.17 Criticality=false
SubjectAlternativeName [
  RFC822Name: accv@accv.es
]

#8: ObjectId: 2.5.29.14 Criticality=false
SubjectKeyIdentifier [
KeyIdentifier [
0000: D2 87 B4 E3 DF 37 27 93   55 F6 56 EA 81 E5 36 CC  .....7'.U.V...6.
0010: 8C 1E 3F BD                                        ..?.
]
]


Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.

Trust this certificate? [no]:  Certificate was added to keystore
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 388 bytes
Apache Maven 3.9.11 (3e54c93a704957b63ee3494413a2b544fd3d825b)
Maven home: /nix/store/g0sd7ss6avg19v1ridrfshs9dmh4y98n-maven-3.9.11/maven
Java version: 21.0.8, vendor: N/A, runtime: /nix/store/m997585izg3jzfc85cjn5indxqcj1w9q-openjdk-21.0.8+9/lib/openjdk
Default locale: en_US, platform encoding: UTF-8
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 1 bytes
OS name: "linux", version: "6.10.14-linuxkit", arch: "aarch64", family: "unix"
waiting for children
building of '/nix/store/fxan5wf62lf9kyjbg0vlwpjwq6lh30bv-testproject-1.2.3-maven-deps.drv^out' from .drv file: read 4095 bytes
[DEBUG] Created new class realm maven.api
...
```
