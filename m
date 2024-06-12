From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Wed, 12 Jun 2024 18:26:41 +0000
Message-ID: <318210.c2163660076@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2163660076
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey and sorry it took me a while to get back to this. It'd be nice to get your approval upon the 4.3.2 version bump (haven't even built it yet):

https://github.com/NixOS/nixpkgs/pull/319354

> I've tried `rm -rf .muse-sounds-manager` and downloaded all Muse Sounds from the beginning again for another time just for good measure. Here's an exact order of what I've tried (only one at a time, uninstalling all other Muse Sounds) and the issue still persists:
> 
>     * Keys
> 
>     * Brass
> 
>     * Guitars Vol. 1
> 
>     * Choir
> 
>     * Harp
> 
>     * Percussion
> 
>     * Strings
> 
>     * Woodwinds
> 
> 
> So, all of the Muse Sounds available. The terminal logs print out the same error message on the `nixpkgs-unstable` version. I've also tried each of these with the AppImage version and I can confirm all of these are recognised with no issues.

So I tried to download all of the sounds mentioned above, and still I can see the muse sounds profile... I don't know what else I can suggest to debug this :/

> Is this in some ways related to how [NixOS cannot run dynamically linked executables](https://nix.dev/guides/faq#how-to-run-non-nix-executables)? (This is an uneducated guess from me noticing logs mentioning the dynamic library `libMuseSamplerCoreLib.so`)

Wait where do you see these lines? I don't see them in either muse-sounds-manager's logs nor in Musescore's ...

Log of muse-sounds-manager-nix :

```
2024-06-12 21:13:23.1243|INFO|Muse.Common.Services.SettingsService|Reloading settings...
2024-06-12 21:13:23.2708|INFO|Muse.Client.Linux.App|Attempting to set the users language to en-US using file /nix/store/yd356vi6542lzfd5604ckji6ldwrj86a-muse-sounds-manager-bin/Assets/Strings/en-US/Localizable.strings
2024-06-12 21:13:23.2882|INFO|Muse.Client.Linux.App|Setting SSL_CERT_DIR to /etc/pki/tls/certs
2024-06-12 21:13:23.2893|INFO|Muse.Client.Linux.App|Setting SSL_CERT_FILE to /etc/pki/tls/certs/ca-bundle.crt
2024-06-12 21:13:23.8391|INFO|Muse.Common.Interop.ServiceCore|Checking to see if the user downloads directory (/home/doron/.muse-sounds-manager/downloads) is writable...
2024-06-12 21:13:23.8715|INFO|Muse.Common.Interop.ServiceCore|Setting download location to /home/doron/.muse-sounds-manager/downloads...
2024-06-12 21:13:23.8736|INFO|Muse.Common.Interop.ServiceCore|Setting Sampler install location to /home/doron/.local/share/MuseSampler/lib/...
2024-06-12 21:13:23.8749|INFO|Muse.Common.Interop.ServiceCore|Setting distribution state to Off...
2024-06-12 21:13:23.8749|INFO|Muse.Common.Interop.ServiceCore|Muse Hub Version: 1.1.0.587
2024-06-12 21:13:23.8749|INFO|Muse.Common.Interop.ServiceCore|Initializing ServiceCore...
2024-06-12 21:13:23.9299|INFO|Muse.Common.Interop.ServiceCore|[MuseDownloaderInitialStateCallbackHandler] ID: 45c041af-ec11-4413-9cb0-7394ff9b4523, Name: Muse Guitars Vol. 1, Item Type: Instrument, State: Installed, Version: 0.9.6
2024-06-12 21:13:23.9354|INFO|Muse.Common.Interop.ServiceCore|[MuseDownloaderInitialStateCallbackHandler] ID: hub, Name: Muse Hub, Item Type: Application, State: Installed, Version: 1.1.0.587
2024-06-12 21:13:23.9360|INFO|Muse.Common.Interop.ServiceCore|[MuseDownloaderInitialStateCallbackHandler] ID: musesampler, Name: MuseSampler, Item Type: Application, State: Installed, Version: 0.6.3.196
2024-06-12 21:13:24.9683|INFO|Muse.Common.Interop.ServiceCore|No resume data file for Muse Hub (hub.resume)

2024-06-12 21:13:25.6894|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|Start processing HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:25.6894|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|Start processing HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:25.6894|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|Start processing HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:25.7277|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Sending HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:25.7277|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Sending HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:25.7277|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Sending HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:26.4031|INFO|Muse.Client.Common.Services.UpdateManager|Checking for updates...
2024-06-12 21:13:26.4154|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|Start processing HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:26.4154|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Sending HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:26.4289|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|Start processing HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:26.4289|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Sending HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:26.4481|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|Start processing HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:26.4481|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Sending HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:26.6915|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Received HTTP response headers after 958.5065ms - 200
2024-06-12 21:13:26.7040|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|End processing HTTP request after 1027.2065ms - 200
2024-06-12 21:13:26.7673|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Received HTTP response headers after 1039.2757ms - 200
2024-06-12 21:13:26.7677|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|End processing HTTP request after 1091.6098ms - 200
2024-06-12 21:13:26.9163|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Received HTTP response headers after 1188.1825ms - 200
2024-06-12 21:13:26.9169|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|End processing HTTP request after 1240.7601ms - 200
2024-06-12 21:13:27.0035|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Received HTTP response headers after 574.3052ms - 200
2024-06-12 21:13:27.0042|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|End processing HTTP request after 575.363ms - 200
2024-06-12 21:13:27.0228|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Received HTTP response headers after 607.0521ms - 200
2024-06-12 21:13:27.0228|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|End processing HTTP request after 607.8278ms - 200
2024-06-12 21:13:27.0956|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Received HTTP response headers after 647.2018ms - 200
2024-06-12 21:13:27.0958|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|End processing HTTP request after 647.8046ms - 200
2024-06-12 21:13:27.0973|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|Start processing HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:27.0973|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Sending HTTP request POST https://muse-webservice.azurewebsites.net/graphql
2024-06-12 21:13:27.3220|INFO|System.Net.Http.HttpClient.CosmosApi.ClientHandler|Received HTTP response headers after 224.3849ms - 200
2024-06-12 21:13:27.3220|INFO|System.Net.Http.HttpClient.CosmosApi.LogicalHandler|End processing HTTP request after 224.9578ms - 200
2024-06-12 21:13:27.3473|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.RegisterHiddenDownloadAction (ItemId=musesampler;ItemType=Application;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/application-builds/c6015d86-5b1b-47f1-87f6-dfd7e8acb442;Version=0.6.3.196;ItemName=MuseSampler) ...
2024-06-12 21:13:27.3512|INFO|Muse.Common.Interop.ServiceCore|Registering Hidden Item (Type: Application, Id: musesampler, Name: MuseSampler)...
2024-06-12 21:13:28.5943|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.ForceItemStateAction (Type=Application;Id=hub;Name=Muse Hub;Version=1.1.0.587;State=Installed) ...
2024-06-12 21:13:28.5954|INFO|Muse.Common.Interop.ServiceCore|Forcing Item State (Type: Application, Id: hub, Name: Muse Hub, Version: 1.1.0.587, State: Installed)...
2024-06-12 21:13:46.5340|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.StartDownloadAction (ItemId=1f7e1d31-6313-4329-a6bc-987cafa7d56d;ItemType=Instrument;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/library-packages/51a2419f-6e2b-49c4-bba7-1d582cd3dce7;Version=0.4.8;ItemName=Muse Keys) ...
2024-06-12 21:13:46.5424|INFO|Muse.Common.Interop.ServiceCore|Downloading Item (Type: Instrument, id: 1f7e1d31-6313-4329-a6bc-987cafa7d56d, Name: Muse Keys)...
2024-06-12 21:13:58.9821|ERROR|Muse.Common.Interop.ServiceCore|File Error; attempting to restart download: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Harpsichord/SFZ/Harpsichord.sts 51a2419f-6e2b-49c4-bba7-1d582cd3dce7 file_open (/home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Harpsichord/SFZ/Harpsichord.sts) error: No such file or directory
2024-06-12 21:13:58.9821|ERROR|Muse.Common.Interop.ServiceCore|Error Alert: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Harpsichord/SFZ/Harpsichord.sts 51a2419f-6e2b-49c4-bba7-1d582cd3dce7 ERROR: (2 No such file or directory) /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Harpsichord/SFZ/Harpsichord.sts
2024-06-12 21:14:03.9053|ERROR|Muse.Common.Interop.ServiceCore|File Error; attempting to restart download: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Celesta/SFZ/Celesta.sts 51a2419f-6e2b-49c4-bba7-1d582cd3dce7 file_open (/home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Celesta/SFZ/Celesta.sts) error: No such file or directory
2024-06-12 21:14:03.9058|ERROR|Muse.Common.Interop.ServiceCore|Error Alert: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Celesta/SFZ/Celesta.sts 51a2419f-6e2b-49c4-bba7-1d582cd3dce7 ERROR: (2 No such file or directory) /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Keys/Celesta/SFZ/Celesta.sts
2024-06-12 21:14:05.6971|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.StartDownloadAction (ItemId=1707eef4-633c-413d-8b1f-725e1cdc05b8;ItemType=Instrument;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/library-packages/ed94d8c3-b200-4757-8608-c456c40911b1;Version=0.4.3;ItemName=Muse Brass) ...
2024-06-12 21:14:05.6971|INFO|Muse.Common.Interop.ServiceCore|Downloading Item (Type: Instrument, id: 1707eef4-633c-413d-8b1f-725e1cdc05b8, Name: Muse Brass)...
2024-06-12 21:14:17.6280|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.StartDownloadAction (ItemId=a1531f7f-6b8d-45ee-81d5-942a329994c4;ItemType=Instrument;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/library-packages/f50d50ae-fbb9-40c5-98bf-fa27dc4f9b83;Version=0.3.16;ItemName=Muse Choir) ...
2024-06-12 21:14:17.6294|INFO|Muse.Common.Interop.ServiceCore|Downloading Item (Type: Instrument, id: a1531f7f-6b8d-45ee-81d5-942a329994c4, Name: Muse Choir)...
2024-06-12 21:14:21.7903|INFO|Muse.Common.Interop.ServiceCore|Finished installItem function!
curl_easy_perform() failed: Couldn't connect to server
2024-06-12 21:14:24.1414|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.StartDownloadAction (ItemId=cba44cea-47bc-4c61-bf57-abcb4e998bc9;ItemType=Instrument;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/library-packages/6dbfa47f-c2fa-4242-96b3-c85c5ac69bdb;Version=0.2.4;ItemName=Muse Harp) ...
2024-06-12 21:14:24.1422|INFO|Muse.Common.Interop.ServiceCore|Downloading Item (Type: Instrument, id: cba44cea-47bc-4c61-bf57-abcb4e998bc9, Name: Muse Harp)...
2024-06-12 21:14:26.2787|ERROR|Muse.Common.Interop.ServiceCore|File Error; attempting to restart download: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Choir/Soprano/SFZ/Soprano.sts f50d50ae-fbb9-40c5-98bf-fa27dc4f9b83 file_open (/home/doron/.muse-sounds-manager/downloads/Instruments/Muse Choir/Soprano/SFZ/Soprano.sts) error: No such file or directory
2024-06-12 21:14:26.2797|ERROR|Muse.Common.Interop.ServiceCore|Error Alert: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Choir/Soprano/SFZ/Soprano.sts f50d50ae-fbb9-40c5-98bf-fa27dc4f9b83 ERROR: (2 No such file or directory) /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Choir/Soprano/SFZ/Soprano.sts
2024-06-12 21:14:28.6608|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.StartDownloadAction (ItemId=54becf84-d723-4417-9c7d-7d0c0ed33596;ItemType=Instrument;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/library-packages/a2fcce96-56e1-4a48-873d-fb7ede49bfe4;Version=0.5.7;ItemName=Muse Percussion) ...
2024-06-12 21:14:28.6608|INFO|Muse.Common.Interop.ServiceCore|Downloading Item (Type: Instrument, id: 54becf84-d723-4417-9c7d-7d0c0ed33596, Name: Muse Percussion)...
2024-06-12 21:14:34.8206|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.StartDownloadAction (ItemId=c242d818-4654-41f6-8659-a8d0f5c9232b;ItemType=Instrument;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/library-packages/b81c59d6-46c0-44e4-b015-b31079dbf1f7;Version=0.4.13;ItemName=Muse Strings) ...
2024-06-12 21:14:34.8276|INFO|Muse.Common.Interop.ServiceCore|Downloading Item (Type: Instrument, id: c242d818-4654-41f6-8659-a8d0f5c9232b, Name: Muse Strings)...
2024-06-12 21:14:35.7521|INFO|Muse.Common.Interop.ServiceCore|Finished installItem function!
curl_easy_perform() failed: Couldn't connect to server
2024-06-12 21:14:49.8257|INFO|Muse.Client.Linux.Services.LinuxMuseBackgroundService|Parsing message Muse.Common.Messages.Actions.StartDownloadAction (ItemId=146bcefa-1588-44e4-9782-59ddc78daa36;ItemType=Instrument;P2PInfoFile=https://muse-webservice.azurewebsites.net/musedownload/library-packages/e615b1ee-2512-4a5d-a85a-a5021cd682e5;Version=0.5.21;ItemName=Muse Woodwinds) ...
2024-06-12 21:14:49.8257|INFO|Muse.Common.Interop.ServiceCore|Downloading Item (Type: Instrument, id: 146bcefa-1588-44e4-9782-59ddc78daa36, Name: Muse Woodwinds)...
2024-06-12 21:15:01.9244|INFO|Muse.Common.Interop.ServiceCore|Finished installItem function!
curl_easy_perform() failed: Couldn't connect to server
2024-06-12 21:15:23.0502|ERROR|Muse.Common.Interop.ServiceCore|File Error; attempting to restart download: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Woodwinds/Flute 2/SFZ/Flute 2.sts e615b1ee-2512-4a5d-a85a-a5021cd682e5 file_open (/home/doron/.muse-sounds-manager/downloads/Instruments/Muse Woodwinds/Flute 2/SFZ/Flute 2.sts) error: No such file or directory
2024-06-12 21:15:23.0502|ERROR|Muse.Common.Interop.ServiceCore|Error Alert: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Woodwinds/Flute 2/SFZ/Flute 2.sts e615b1ee-2512-4a5d-a85a-a5021cd682e5 ERROR: (2 No such file or directory) /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Woodwinds/Flute 2/SFZ/Flute 2.sts
2024-06-12 21:15:25.1826|ERROR|Muse.Common.Interop.ServiceCore|File Error; attempting to restart download: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Percussion/Snare/SFZ/Snare.sts a2fcce96-56e1-4a48-873d-fb7ede49bfe4 file_open (/home/doron/.muse-sounds-manager/downloads/Instruments/Muse Percussion/Snare/SFZ/Snare.sts) error: No such file or directory
2024-06-12 21:15:25.1828|ERROR|Muse.Common.Interop.ServiceCore|Error Alert: 2: /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Percussion/Snare/SFZ/Snare.sts a2fcce96-56e1-4a48-873d-fb7ede49bfe4 ERROR: (2 No such file or directory) /home/doron/.muse-sounds-manager/downloads/Instruments/Muse Percussion/Snare/SFZ/Snare.sts
2024-06-12 21:15:25.6668|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|HttpMessageHandler expired after 120000ms for client 'CosmosApi'
2024-06-12 21:15:27.4369|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|HttpMessageHandler expired after 120000ms for client 'ImageManager'
2024-06-12 21:15:35.6811|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 2 items
2024-06-12 21:15:35.6913|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 2.4978ms - processed: 1 items - remaining: 1 items
2024-06-12 21:15:45.6919|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:15:45.6919|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0052ms - processed: 0 items - remaining: 1 items
2024-06-12 21:15:48.4985|INFO|Muse.Common.Interop.ServiceCore|Finished installItem function!
curl_easy_perform() failed: Couldn't connect to server
2024-06-12 21:15:55.6929|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:15:55.6929|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0038ms - processed: 0 items - remaining: 1 items
2024-06-12 21:16:05.6945|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:16:05.6950|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0054ms - processed: 0 items - remaining: 1 items
2024-06-12 21:16:15.6953|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:16:15.6953|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0025ms - processed: 0 items - remaining: 1 items
2024-06-12 21:16:25.6959|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:16:25.6959|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0027ms - processed: 0 items - remaining: 1 items
2024-06-12 21:16:35.6967|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:16:35.6967|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0023ms - processed: 0 items - remaining: 1 items
2024-06-12 21:16:39.5147|INFO|Muse.Common.Interop.ServiceCore|Finished installItem function!
curl_easy_perform() failed: Couldn't connect to server
2024-06-12 21:16:45.6973|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:16:45.6973|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0055ms - processed: 0 items - remaining: 1 items
2024-06-12 21:16:55.6978|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:16:55.6978|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0046ms - processed: 0 items - remaining: 1 items
2024-06-12 21:17:05.6983|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:17:05.6983|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0042ms - processed: 0 items - remaining: 1 items
2024-06-12 21:17:15.6989|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:17:15.6989|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0071ms - processed: 0 items - remaining: 1 items
2024-06-12 21:17:25.7004|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:17:25.7004|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0046ms - processed: 0 items - remaining: 1 items
2024-06-12 21:17:35.7009|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:17:35.7009|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0039ms - processed: 0 items - remaining: 1 items
2024-06-12 21:17:45.7020|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:17:45.7020|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0021ms - processed: 0 items - remaining: 1 items
2024-06-12 21:17:55.7026|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:17:55.7027|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0032ms - processed: 0 items - remaining: 1 items
2024-06-12 21:18:05.7032|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:18:05.7032|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0034ms - processed: 0 items - remaining: 1 items
2024-06-12 21:18:15.7039|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:18:15.7039|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0036ms - processed: 0 items - remaining: 1 items
2024-06-12 21:18:25.7043|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:18:25.7043|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0039ms - processed: 0 items - remaining: 1 items
2024-06-12 21:18:35.7087|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:18:35.7087|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0047ms - processed: 0 items - remaining: 1 items
2024-06-12 21:18:45.7092|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:18:45.7179|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 8.5781ms - processed: 0 items - remaining: 1 items
2024-06-12 21:18:55.7183|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:18:55.7183|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0033ms - processed: 0 items - remaining: 1 items
2024-06-12 21:19:05.7188|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:19:05.7188|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0034ms - processed: 0 items - remaining: 1 items
2024-06-12 21:19:15.7192|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:19:15.7192|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0023ms - processed: 0 items - remaining: 1 items
2024-06-12 21:19:25.7195|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Starting HttpMessageHandler cleanup cycle with 1 items
2024-06-12 21:19:25.7197|DEBUG|Microsoft.Extensions.Http.DefaultHttpClientFactory|Ending HttpMessageHandler cleanup cycle after 0.0037ms - processed: 0 items - remaining: 1 items
2024-06-12 21:19:28.7271|INFO|Muse.Common.Interop.ServiceCore|Finished installItem function!
curl_easy_perform() failed: Couldn't connect to server
2024-06-12 21:19:29.4542|INFO|Muse.Common.Interop.ServiceCore|Finished installItem function!
curl_easy_perform() failed: Couldn't connect to server
2024-06-12 21:19:32.0456|INFO|Muse.Common.Interop.ServiceCore|Saving P2P state
2024-06-12 21:19:32.6254|INFO|Muse.Common.Interop.ServiceCore|Completed save/resume data saving
2024-06-12 21:19:32.6257|INFO|Muse.Common.Interop.ServiceCore|Shutting down
```

And log of Musescore:

```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
21:20:18.087 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/doron/.local/share/MuseScore/MuseScore4/logs/MuseScore_240612_212018.log
21:20:18.087 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore 4.3.1, build number  ===
21:20:18.089 | INFO  | main_thread     | LanguagesService::effectiveLanguageCode | System language code: "en-IL"
21:20:18.091 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
21:20:18.091 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
21:20:18.092 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
21:20:18.092 | INFO  | 140289662510784 | IpcServer::listen | id: "3e2040fc88a548ca973ad0641128643e"
21:20:18.530 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
21:20:18.974 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/doron/.local/share/MuseScore/MuseScore4/shortcuts.xml"): device not open
21:20:18.976 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/doron/.local/share/MuseScore/MuseScore4/midi_mappings.xml"): device not open
21:20:19.050 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/doron/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
21:20:19.050 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/doron/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
21:20:19.463 | ERROR | main_thread     | PluginsConfiguration::updatePluginsConfiguration | [401] The file does not exist
21:20:20.342 | WARN  | main_thread     | Qt              | Dropping not implement for QtQuick on Wayland yet!
21:20:20.357 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.357 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.359 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.359 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.361 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.361 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.362 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.362 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.363 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.363 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.364 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.364 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.366 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.366 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.367 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.367 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.368 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

21:20:20.368 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
21:20:20.846 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"

21:20:20.846 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"
21:20:20.850 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:20.850 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:20.850 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:20.850 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:20.858 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"

21:20:20.858 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"
21:20:20.861 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:20.861 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:20.861 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:20.861 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.110 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"

21:20:21.110 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"
21:20:21.113 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.113 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.113 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.113 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.120 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"

21:20:21.120 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"
21:20:21.123 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.123 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.123 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.123 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.450 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"

21:20:21.450 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"
21:20:21.452 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.452 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.452 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.453 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.459 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"

21:20:21.459 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:413:17: QML ToolButton: Binding loop detected for property "implicitHeight"
21:20:21.462 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.462 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.462 | ERROR | main_thread     | App::run        | error: file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"

21:20:21.462 | WARN  | main_thread     | Qt              | file:///nix/store/20nrlmvmflghnqs5xbna8mn1fb345cf2-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Dialogs/DefaultFileDialog.qml:309:21: QML Button: Binding loop detected for property "implicitHeight"
21:20:21.758 | ERROR | 140288169879232 | DirReader::fileData | failed open file: /home/doron/desktop/music/Thumbnails/thumbnail.png
21:20:22.965 | ERROR | main_thread     | UpdateScenario::doCheckForUpdate | Unable to check for update, error: [1701]
21:20:23.551 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: file-open
21:20:23.551 | INFO  | main_thread     | ProjectActionsController::openProject | Try open project: url = "file:///home/doron/desktop/music/Honeysuckle Rose - transcription.mscz" , displayNameOverride = "Honeysuckle Rose - transcription"
21:20:24.899 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:20:24.902 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:20:24.920 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:20:24.921 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:20:26.562 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:20:26.563 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:20:34.712 | WARN  | main_thread     | Qt              | Wayland does not support QWindow::requestActivate()
21:20:35.896 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-escape
21:20:37.717 | WARN  | main_thread     | Qt              | QQmlComponent: Created graphical object was not placed in the graphics scene.
21:20:37.912 | ERROR | main_thread     | UiActionsRegister::actionState | not found action with code: play-next-chord
21:20:37.912 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: notation-move-right
21:20:38.782 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-escape
21:20:40.458 | WARN  | main_thread     | Qt              | QQmlComponent: Created graphical object was not placed in the graphics scene.
21:20:43.037 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:43.321 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:43.355 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:43.386 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:43.419 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:43.451 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:44.158 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:44.777 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:46.170 | ERROR | main_thread     | UiActionsRegister::actionState | not found action with code: play-prev-chord
21:20:46.170 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-left
21:20:46.597 | ERROR | main_thread     | UiActionsRegister::actionState | not found action with code: play-prev-chord
21:20:46.597 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: notation-move-left
21:20:48.034 | WARN  | main_thread     | Qt              | QQmlComponent: Created graphical object was not placed in the graphics scene.
21:20:58.621 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:58.921 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:58.955 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:58.986 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.018 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.051 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.083 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.114 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.146 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.179 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.210 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-down
21:20:59.773 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: nav-trigger-control
21:20:59.793 | INFO  | main_thread     | ActionsDispatcher::dispatch | try call action: playback-setup
21:20:59.829 | WARN  | main_thread     | Qt              | Wayland does not support QWindow::requestActivate()
21:21:04.605 | ERROR | 140289115150016 | SynthResolver::resolveSynth | invalid audio source params for trackId: 0
21:21:04.607 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:21:04.608 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:21:09.531 | ERROR | 140289115150016 | SynthResolver::resolveSynth | invalid audio source params for trackId: 1
21:21:09.533 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:21:09.535 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:21:11.224 | ERROR | 140289115150016 | SynthResolver::resolveSynth | invalid audio source params for trackId: 0
21:21:11.225 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
21:21:11.226 | INFO  | 140289115150016 | FluidSynth::addSoundFonts | success load soundfont: /nix/store/zr6mfrrad948yy00qp77j50dqy885iqp-musescore-4.3.1/share/mscore-4.3/sound/MS Basic.sf3
```
