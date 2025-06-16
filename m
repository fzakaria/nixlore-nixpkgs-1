From: "vtechev" <vtechev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-horizon-client: Can't see yubikey piv
Date: Mon, 16 Jun 2025 19:44:19 +0000
Message-ID: <417330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417330
X-GitHub-Login: vtechev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Previously on 24.11, I was able to use `vmware-horizon-client` with PIV certificates stored on a yubikey. After upgrading to 25.05, the client reports the error "Access denied. No valid certificate provided." on attempting to connect to the server.

Launching from the commandline, the message "Entity: line 1: parser error : Document is empty" also shows up in the console.

### Steps to reproduce

Just install and try to log in to a server that wants a PIV cert.

### Expected behaviour

Application should proceed with the authentication flow, either prompting to select a certificate or for a PIN

### Screenshots

_No response_

### Relevant log output
```console
2025-06-16 13:10:26.818-06:00: vmware-view 85012| Init:198: Log for pid=85012 version=8.13.0-9995429239
2025-06-16 13:10:26.822-06:00: vmware-view 85012| CupsLoadLibrary:68: Error opening libcups shared library
2025-06-16 13:10:26.822-06:00: vmware-view 85012| Initialize:162: Failed to load libcups shared library
2025-06-16 13:10:26.822-06:00: vmware-view 85012| Attempting to load cryptoki module /usr/lib/vmware/view/pkcs11/libopenscpkcs11.so
2025-06-16 13:10:26.822-06:00: vmware-view 85012| Init:243: Client is initializing...
2025-06-16 13:10:26.822-06:00: vmware-view 85012| RegisterTypes:42: Registering types...
2025-06-16 13:10:26.822-06:00: vmware-view 85012| Could not open module /usr/lib/vmware/view/pkcs11/libopenscpkcs11.so: /usr/lib/vmware/libcrypto.so.3: version `OPENSSL_3.4.0' not found (required by /usr/lib/vmware/view/pkcs11/libopenscpkcs11.so)
2025-06-16 13:10:26.822-06:00: vmware-view 85012| Loaded 0 modules from /usr/lib/vmware/view/pkcs11
2025-06-16 13:10:26.830-06:00: vmware-view 85012| Init:211: SSL FIPs is installed successfully.
2025-06-16 13:10:26.830-06:00: vmware-view 85012| Init:219: gtkmm is already initialized.
2025-06-16 13:10:26.830-06:00: vmware-view 85012| InitLocalization:176: Skip localization initialization due to no valid localized message domain or path set.
2025-06-16 13:10:26.830-06:00: vmware-view 85012| Init:236: Disable RDP due to rdp client unavailable.
2025-06-16 13:10:26.830-06:00: vmware-view 85012| Init:264: View client is running in non-FIPS mode.
2025-06-16 13:10:26.949-06:00: vmware-view 85012| CdkUtil_SetIpProtocolUsage: setting dual as the addressing mode.
2025-06-16 13:10:26.949-06:00: vmware-view 85012| Built using OpenSSL 3.0.14 4 Jun 2024
2025-06-16 13:10:26.949-06:00: vmware-view 85012| Using libcurl/8.7.1 OpenSSL/3.0.14 zlib/1.3
2025-06-16 13:10:26.949-06:00: vmware-view 85012| SSL settings from Client: TLSv1_1Disabled = true, TLSv1_2Disabled = false, Cipher String = !aNULL:kECDH+AESGCM:ECDH+AESGCM:RSA+AESGCM:kECDH+AES:ECDH+AES:RSA+AES, TLSv1_3Disabled = false, Cipher Suites = TLS_AES_256_GCM_SHA384:TLS_CHACHA20_POLY1305_SHA256:TLS_AES_128_GCM_SHA256, Signature Algorithms = , Support Groups = 
2025-06-16 13:10:26.950-06:00: vmware-view 85012| CdkKillSwitch_SetBENITServerConnectionMode: BENIT server connection mode setting: 
2025-06-16 13:10:26.950-06:00: vmware-view 85012| CdkKillSwitch_SetBENITServerConnectionCounts: BENIT server connection mode counts: TCP 1, UDP 0
2025-06-16 13:10:26.950-06:00: vmware-view 85012| Failed to open file “/etc/vmware/udpProxy/config”: No such file or directory
2025-06-16 13:10:26.951-06:00: vmware-view 85012| UDPProxy_Initialize: UDP proxy listening on local port 36929...
2025-06-16 13:10:26.951-06:00: vmware-view 85012| CdkConnection_SetLoopbackPort: loopback port: 36929.
2025-06-16 13:10:26.952-06:00: vmware-view 85012| Failed to exec kreadconfig --file kscreensaverrc --group ScreenSaver --key Enabled, error: Failed to execute child process “kreadconfig” (No such file or directory)
2025-06-16 13:10:26.952-06:00: vmware-view 85012| Desktop env: 2, idle delay: 0
2025-06-16 13:10:26.962-06:00: vmware-view 85012| Fail to get brokerName in the horizon file "/tmp/vmware-USERNAME/pipe/pid5840-1750099071059459.info".
2025-06-16 13:10:26.962-06:00: vmware-view 85012| Fail to get brokerName in the horizon file "/tmp/vmware-USERNAME/pipe/pid81634-1750100937447874.info".
2025-06-16 13:10:26.973-06:00: vmware-view 85012| Using glib version 2.84.1
2025-06-16 13:10:26.973-06:00: vmware-view 85012| Using gtk+ version 3.24.49
2025-06-16 13:10:26.973-06:00: vmware-view 85012| Using window manager KWin
2025-06-16 13:10:27.063-06:00: vmware-view 85012| g_object_get: assertion 'G_IS_OBJECT (object)' failed
2025-06-16 13:10:27.063-06:00: vmware-view 85012| cdk_broker_view_clear: assertion 'CDK_IS_BROKER_VIEW(view)' failed
2025-06-16 13:10:27.063-06:00: vmware-view 85012| cdk_broker_view_add_item: assertion 'CDK_IS_BROKER_VIEW(view)' failed
2025-06-16 13:10:27.063-06:00: vmware-view 85012| g_object_set: assertion 'G_IS_OBJECT (object)' failed
2025-06-16 13:10:27.063-06:00: vmware-view 85012| g_object_set: assertion 'G_IS_OBJECT (object)' failed
2025-06-16 13:10:27.068-06:00: vmware-view 85012| display server protocol: wayland
2025-06-16 13:10:34.545-06:00: vmware-view 85012| cdk_server_is_ws1_access: assertion 'CDK_IS_SERVER(server)' failed
2025-06-16 13:10:35.958-06:00: vmware-view 85012| Disconnect:1444: Disconnecting server https://SERVICE.DOMAIN:443/
2025-06-16 13:10:35.958-06:00: vmware-view 85012| HandoffToWorkspaceOne:1231: (562D90B18930) The server is not in Workspace ONE mode.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:35.958-06:00: vmware-view 85012| Icon cache root dir will be: /home/USERNAME/.vmware/icon/.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkFs_CopyDirectoryInfo: directory /home/USERNAME/.vmware/icon/ is empty.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkConnection_SetUrlAndQueries: Connection url: https://SERVICE.DOMAIN:443/.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Name (1)
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkConnection_SetEffectiveUrl: Connection protocol: https, host: SERVICE.DOMAIN, hostname type: Name, port: 443, path: /, secure: true.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkConnection_SetEffectiveUrl: Synthetic url: SERVICE.DOMAIN:443, interface: (null), scope: -1.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| SetVerificationMode:89: SSL security mode: 2.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| SetTunnelConnectionCertificateMode:798: tunnel connection certificate checking mode : 1.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CdkKillSwitch_SetHomeSiteRedirection: Enable the home site redirection.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| CancelLaunch:423: (562D8F66A830) Has no pending launching.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| TaskCombiner: CdkGetConfigurationTask(TODO) added, group task num:1, total task num:1.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| TaskCombiner: CdkSetLocaleTask(TODO) added, group task num:2, total task num:2.
2025-06-16 13:10:35.958-06:00: vmware-view 85012| TaskCombiner: Group Tasks(2):CdkGetConfigurationTask(TODO),CdkSetLocaleTask(TODO),
2025-06-16 13:10:35.962-06:00: vmware-view 85012| CdkConnection_SetProxy: Proxy: (null), type: 0.
2025-06-16 13:10:35.973-06:00: vmware-view 85012| CdkDnsLookup_ResolveAddress: Unable to resolve server name SERVICE.DOMAIN for IPv6.
2025-06-16 13:10:35.974-06:00: vmware-view 85012| CdkConnection_CheckPeerReachabilityImpl: peer reachability check returns 1 with error 0.
2025-06-16 13:10:35.974-06:00: vmware-view 85012| udpProxyLib: socket 101 transition to state SYN_SENT, reason FECSocketDoConnect refCount 4

2025-06-16 13:10:36.056-06:00: vmware-view 85012| udpProxyLib: socket 101 transition to state CLOSED, reason FECSocketDoClose refCount 6

2025-06-16 13:10:36.056-06:00: vmware-view 85012| CdkConnection_SetReachability: reachability: 1.
2025-06-16 13:10:36.056-06:00: vmware-view 85012| CdkConnection_SetUserMode: Connection user mode: Mixed-mode.
2025-06-16 13:10:36.056-06:00: vmware-view 85012| CdkConnection_SetPreferredAddress: Preferred server address: 198.102.154.43.
2025-06-16 13:10:36.056-06:00: vmware-view 85012| CdkConnection_SetAddressType: Connection address type: IPv4 (2)
2025-06-16 13:10:36.056-06:00: vmware-view 85012| udpProxyLib: FECSocketDestroy: Destroying listen socket 101

2025-06-16 13:10:36.534-06:00: vmware-view 85012| TaskCombiner: CreateRequest for CdkSetLocaleTask(REDY).
2025-06-16 13:10:36.535-06:00: vmware-view 85012| CdkUtil_SetLocalAddress: local ip address 10.0.2.181 is being picked.
2025-06-16 13:10:36.535-06:00: vmware-view 85012| Send request successful: 0x562d90b3e7f0
2025-06-16 13:10:36.709-06:00: vmware-view 85012| Verify server's certificate for Request 0x562d90b3b190
2025-06-16 13:10:36.709-06:00: vmware-view 85012| Find rpc request 0x562d90b3b190 from list
2025-06-16 13:10:36.721-06:00: vmware-view 85012| Read 143 certificates from system store.
2025-06-16 13:10:36.721-06:00: vmware-view 85012| Need to download CRL from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| Potentially rejecting cert: Unable to verify certificate revocation status. (4)
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 1.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| Got a response to request 1.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkBrokerTaskListener_OnXmlResponse: The response is invalid.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| TaskCombiner: Skip repeated adding same task(CdkSetLocaleTask) into combiner.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetUrlAndQueries: Connection url: http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Name (1)
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetEffectiveUrl: Connection protocol: http, host: crl.sectigo.com, hostname type: Name, port: 80, path: /SectigoRSAOrganizationValidationSecureServerCA.crl, secure: false.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetEffectiveUrl: Synthetic url: crl.sectigo.com:80, interface: (null), scope: -1.
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetAddressType: Connection address type: Unknown (1)
2025-06-16 13:10:36.722-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Name (1)
2025-06-16 13:10:36.722-06:00: vmware-view 85012| Downloading data from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl
2025-06-16 13:10:37.136-06:00: vmware-view 85012| CdkUrlDownloader_OnResponse: Downloaded 2018942 bytes from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl
2025-06-16 13:10:37.634-06:00: vmware-view 85012| TaskCombiner: CreateRequest for CdkSetLocaleTask(REDY).
2025-06-16 13:10:37.648-06:00: vmware-view 85012| Send request successful: 0x562d8f3c0400
2025-06-16 13:10:37.825-06:00: vmware-view 85012| Verify server's certificate for Request 0x562d90b2f000
2025-06-16 13:10:37.825-06:00: vmware-view 85012| Find rpc request 0x562d90b2f000 from list
2025-06-16 13:10:37.825-06:00: vmware-view 85012| Found CRL from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl in cache.
2025-06-16 13:10:37.851-06:00: vmware-view 85012| Need to download CRL from http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl.
2025-06-16 13:10:37.851-06:00: vmware-view 85012| Potentially rejecting cert: Unable to verify certificate revocation status. (4)
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 2.
2025-06-16 13:10:37.852-06:00: vmware-view 85012| Got a response to request 2.
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkBrokerTaskListener_OnXmlResponse: The response is invalid.
2025-06-16 13:10:37.852-06:00: vmware-view 85012| TaskCombiner: Skip repeated adding same task(CdkSetLocaleTask) into combiner.
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetUrlAndQueries: Connection url: http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl.
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Name (1)
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetEffectiveUrl: Connection protocol: http, host: crl.usertrust.com, hostname type: Name, port: 80, path: /USERTrustRSACertificationAuthority.crl, secure: false.
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetEffectiveUrl: Synthetic url: crl.usertrust.com:80, interface: (null), scope: -1.
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetAddressType: Connection address type: Unknown (1)
2025-06-16 13:10:37.852-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Name (1)
2025-06-16 13:10:37.852-06:00: vmware-view 85012| Downloading data from http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl
2025-06-16 13:10:37.931-06:00: vmware-view 85012| CdkUrlDownloader_OnResponse: Downloaded 1275 bytes from http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl
2025-06-16 13:10:38.408-06:00: vmware-view 85012| TaskCombiner: CreateRequest for CdkSetLocaleTask(REDY).
2025-06-16 13:10:38.408-06:00: vmware-view 85012| Send request successful: 0x562d9163ccf0
2025-06-16 13:10:38.578-06:00: vmware-view 85012| Verify server's certificate for Request 0x562d90b37fd0
2025-06-16 13:10:38.578-06:00: vmware-view 85012| Find rpc request 0x562d90b37fd0 from list
2025-06-16 13:10:38.578-06:00: vmware-view 85012| Found CRL from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl in cache.
2025-06-16 13:10:38.601-06:00: vmware-view 85012| Found CRL from http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl in cache.
2025-06-16 13:10:38.602-06:00: vmware-view 85012| Alt name 0 matches hostname SERVICE.DOMAIN
2025-06-16 13:10:38.602-06:00: vmware-view 85012| Found a valid EKU: TLS Web Server Authentication
2025-06-16 13:10:38.778-06:00: vmware-view 85012| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 3.
2025-06-16 13:10:38.778-06:00: vmware-view 85012| Got a response to request 3.
2025-06-16 13:10:38.778-06:00: vmware-view 85012| TaskCombiner: ParseResult for CdkSetLocaleTask(PEND).
2025-06-16 13:10:38.778-06:00: vmware-view 85012| TaskCombiner: CdkSetLocaleTask(DONE) removed, group task num:1, total task num:1.
2025-06-16 13:10:38.778-06:00: vmware-view 85012| TaskCombiner: SetResult for CdkSetLocaleTask(DONE).
2025-06-16 13:10:38.779-06:00: vmware-view 85012| CdkCryptoTask_GenerateCryptoKeys:665 Data protection context initialized successfully.
2025-06-16 13:10:38.779-06:00: vmware-view 85012| CdkCryptoTask_ParseKeyParametersNode:783 Key materials from server are all valid and final keys are generated.
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param name: enableCredentialCleanupForHTMLAccess
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param value: false
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param name: clientHideServerInformation
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param value: false
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param name: clientHideDomainList
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param value: false
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param name: alwaysSendRdsLicense
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param value: true
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param name: sendRdsLicense
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param value: true
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param name: smartCardHintPrompt
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got Client Conf param value: true
2025-06-16 13:10:38.779-06:00: vmware-view 85012| CdkAuthenticationTask_AuthenticateForTask: Got authentication method 'cert-auth'.
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Login as current user is not enabled.
2025-06-16 13:10:38.779-06:00: vmware-view 85012| Got non-disclaimer auth method and cert was previously requested; prompting user for a certificate.
2025-06-16 13:10:38.780-06:00: vmware-view 85012| Found CRL from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl in cache.
2025-06-16 13:10:38.803-06:00: vmware-view 85012| Found CRL from http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl in cache.
2025-06-16 13:10:38.803-06:00: vmware-view 85012| Alt name 0 matches hostname SERVICE.DOMAIN
2025-06-16 13:10:38.803-06:00: vmware-view 85012| Found a valid EKU: TLS Web Server Authentication
2025-06-16 13:10:38.803-06:00: vmware-view 85012| OnAuthenticationLoad:1924: Auth Type is (X509_Certificate)
2025-06-16 13:10:38.803-06:00: vmware-view 85012| AuthInfoCallback:832: Authentication is requested for type X509_Certificate, peer certificate error code 0
2025-06-16 13:10:38.803-06:00: vmware-view 85012| TaskCombiner: SetResult for CdkGetConfigurationTask(PEND).
2025-06-16 13:10:38.803-06:00: vmware-view 85012| TaskCombiner: CdkGetConfigurationTask(PEND) removed, group task num:0, total task num:0.
2025-06-16 13:10:38.803-06:00: vmware-view 85012| OnAuthenticationRequired:1725: Auth Type is (X509_Certificate)
2025-06-16 13:10:38.803-06:00: vmware-view 85012| X509Authenticate:105: CdkCryptoki module is not initialized
2025-06-16 13:10:38.803-06:00: vmware-view 85012| SubmitAuthInfo:1378: Submitting auth info for X509_Certificate.
2025-06-16 13:10:38.803-06:00: vmware-view 85012| Send request successful: 0x562d91659060
2025-06-16 13:10:38.961-06:00: vmware-view 85012| Verify server's certificate for Request 0x562d90b37fd0
2025-06-16 13:10:38.961-06:00: vmware-view 85012| Find rpc request 0x562d90b37fd0 from list
2025-06-16 13:10:38.961-06:00: vmware-view 85012| Found CRL from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl in cache.
2025-06-16 13:10:38.984-06:00: vmware-view 85012| Found CRL from http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl in cache.
2025-06-16 13:10:38.984-06:00: vmware-view 85012| Alt name 0 matches hostname SERVICE.DOMAIN
2025-06-16 13:10:38.984-06:00: vmware-view 85012| Found a valid EKU: TLS Web Server Authentication
2025-06-16 13:10:39.153-06:00: vmware-view 85012| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 4.
2025-06-16 13:10:39.153-06:00: vmware-view 85012| Got a response to request 4.
2025-06-16 13:10:39.631-06:00: vmware-view 85012| Send request successful: 0x562d92b090e0
2025-06-16 13:10:39.748-06:00: vmware-view 85012| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 5.
2025-06-16 13:10:39.748-06:00: vmware-view 85012| Got a response to request 5.
2025-06-16 13:10:39.750-06:00: vmware-view 85012| CdkCryptoTask_GenerateCryptoKeys:665 Data protection context initialized successfully.
2025-06-16 13:10:39.750-06:00: vmware-view 85012| CdkCryptoTask_ParseKeyParametersNode:783 Key materials from server are all valid and final keys are generated.
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param name: enableCredentialCleanupForHTMLAccess
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param value: false
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param name: clientHideServerInformation
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param value: false
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param name: clientHideDomainList
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param value: false
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param name: alwaysSendRdsLicense
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param value: true
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param name: sendRdsLicense
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param value: true
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param name: smartCardHintPrompt
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Got Client Conf param value: true
2025-06-16 13:10:39.750-06:00: vmware-view 85012| CdkAuthenticationTask_AuthenticateForTask: Got authentication method 'cert-auth'.
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Login as current user is not enabled.
2025-06-16 13:10:39.750-06:00: vmware-view 85012| Found CRL from http://crl.sectigo.com/SectigoRSAOrganizationValidationSecureServerCA.crl in cache.
2025-06-16 13:10:39.773-06:00: vmware-view 85012| Found CRL from http://crl.usertrust.com/USERTrustRSACertificationAuthority.crl in cache.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| Alt name 0 matches hostname SERVICE.DOMAIN
2025-06-16 13:10:39.774-06:00: vmware-view 85012| Found a valid EKU: TLS Web Server Authentication
2025-06-16 13:10:39.774-06:00: vmware-view 85012| OnAuthenticationLoad:1924: Auth Type is (Cert_Auth)
2025-06-16 13:10:39.774-06:00: vmware-view 85012| AuthInfoCallback:832: Authentication is requested for type Cert_Auth, peer certificate error code 0
2025-06-16 13:10:39.774-06:00: vmware-view 85012| OnConnected:2747: Server 'https://SERVICE.DOMAIN:443/' connected.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| OnConnected:2753: The effective url is https://SERVICE.DOMAIN:443/.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| OnConnected:2760: The guid of server is 99d9e650-fc46-4d88-ae3c-e14abf0fbc23.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| OnConnected:2773: Hide server info is false
2025-06-16 13:10:39.774-06:00: vmware-view 85012| ShouldCreateBrokerCacheDir:4599: Broker protocol major version: 14.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| ShouldCreateBrokerCacheDir:4600: Client default protocol major version: 15.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| TryToCreateBrokerCacheDir:4567: Create the cache dir for the broker 'SERVICE.DOMAIN'.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| CreateBrokerCacheDir:4642: Failed to create the cache dir for broker 'SERVICE.DOMAIN'.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| HandoffToWorkspaceOne:1231: (562D90B18930) The server is not in Workspace ONE mode.
2025-06-16 13:10:39.774-06:00: vmware-view 85012| OnAuthenticationRequired:1725: Auth Type is (Cert_Auth)
2025-06-16 13:10:39.774-06:00: vmware-view 85012| SubmitAuthInfo:1378: Submitting auth info for Cert_Auth.
2025-06-16 13:10:39.775-06:00: vmware-view 85012| Send request successful: 0x562d92b0d880
2025-06-16 13:10:39.860-06:00: vmware-view 85012| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 6.
2025-06-16 13:10:39.860-06:00: vmware-view 85012| Got a response to request 6.
2025-06-16 13:10:39.860-06:00: vmware-view 85012| ErrorCallback:991: The task 'CdkSubmitCertAuthTask' failed with error: Access denied. No valid certificate provided. (domain=2267, code=3).
2025-06-16 13:10:39.860-06:00: vmware-view 85012| OnError:71: Handling error 'Access denied. No valid certificate provided.' (domain=2267(CDK_BROKER_ERROR), code=3) from task CdkSubmitCertAuthTask.
2025-06-16 13:10:39.860-06:00: vmware-view 85012| cdk_application_on_server_fatal_error: received fatal error 'Access denied. No valid certificate provided.', disconnect server and show error message.
2025-06-16 13:10:39.860-06:00: vmware-view 85012| Disconnect:1444: Disconnecting server https://SERVICE.DOMAIN:443/
2025-06-16 13:10:39.860-06:00: vmware-view 85012| CancelLaunch:423: (562D8F66A830) Has no pending launching.
2025-06-16 13:10:39.860-06:00: vmware-view 85012| Disconnecting from broker https://SERVICE.DOMAIN:443/
2025-06-16 13:10:39.860-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:39.860-06:00: vmware-view 85012| CdkConnection_SetUrlAndQueries: Connection url: .
2025-06-16 13:10:39.860-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:39.864-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:39.864-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:39.864-06:00: vmware-view 85012| Reseting global state of libcdk.
2025-06-16 13:10:39.864-06:00: vmware-view 85012| CdkUtil_SetLocalAddress: fd -1 < 0, not retrieving local address.
2025-06-16 13:10:39.864-06:00: vmware-view 85012| OnLoggedOut:2930: Server (562D90B18930) has logged out.
2025-06-16 13:10:39.864-06:00: vmware-view 85012| CancelLaunch:423: (562D8F66A830) Has no pending launching.
2025-06-16 13:10:39.864-06:00: vmware-view 85012| CdkTask_FindOrRequestTask: assertion 'CDK_IS_ROOT_TASK(root)' failed
2025-06-16 13:10:39.865-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:39.865-06:00: vmware-view 85012| CdkConnection_SetUrlAndQueries: Connection url: .
2025-06-16 13:10:39.865-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:39.865-06:00: vmware-view 85012| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2025-06-16 13:10:46.366-06:00: vmware-view 85012| Client quits now.
2025-06-16 13:10:46.366-06:00: vmware-view 85012| Exit:284: Client is finalizing...
2025-06-16 13:10:46.368-06:00: vmware-view 85012| Exit:367: crtbora is uninitialized.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.803882.fd4871834379`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/cc9rha628bz2qn0npk9rm474zc5x0iya-nixos-25.05/nixos`

### Notify maintainers

omg there are no maintainers listed

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417330
