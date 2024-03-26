From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kavita: 0.7.1.4 -> 0.7.13
Date: Tue, 26 Mar 2024 13:24:19 +0000
Message-ID: <281236.r1960373974@nixpkgs.nixlore.dev>
In-Reply-To: <281236@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236#pullrequestreview-1960373974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests are failing:
```
kavita # [  979.738746] kavita[14893]: [Kavita] [2024-03-26 04:37:51.333 +00:00  9] [Fatal] API.Program Running MigrateLibrariesToHaveAllFileTypes migration - Completed. This is not an error
kavita # [  979.784446] kavita[14893]: [Kavita] [2024-03-26 04:37:51.378 +00:00  9] [Information] API.Program Running Migrations - complete
kavita # [  979.802062] kavita[14893]: [Kavita] [2024-03-26 04:37:51.385 +00:00  1] [Error]  There was an error setting base url
kavita # [  979.803021] kavita[14893]: System.IO.DirectoryNotFoundException: Could not find a part of the path '/var/lib/kavita/@version@/index.html'.
kavita # [  979.804095] kavita[14893]:    at Interop.ThrowExceptionForIoErrno(ErrorInfo errorInfo, String path, Boolean isDirError)
kavita # [  979.805046] kavita[14893]:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String path, OpenFlags flags, Int32 mode, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException)
kavita # [  979.806432] kavita[14893]:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64& fileLength, UnixFileMode& filePermissions, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException)
kavita # [  979.808773] kavita[14893]:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode)
kavita # [  979.810299] kavita[14893]:    at System.IO.StreamReader.ValidateArgsAndOpenPath(String path, Encoding encoding, Int32 bufferSize)
kavita # [  979.811350] kavita[14893]:    at System.IO.StreamReader..ctor(String path, Encoding encoding)
kavita # [  979.812097] kavita[14893]:    at HtmlAgilityPack.HtmlDocument.Load(String path)
kavita # [  979.812736] kavita[14893]:    at API.Startup.UpdateBaseUrlInIndex(String baseUrl) in /build/source/API/Startup.cs:line 409
kavita # [  979.820871] kavita[14893]: [Kavita] [2024-03-26 04:37:51.414 +00:00  1] [Fatal] Microsoft.AspNetCore.Hosting.Diagnostics Application startup exception
kavita # [  979.822081] kavita[14893]: System.ArgumentException: The path must be absolute. (Parameter 'root')
kavita # [  979.823054] kavita[14893]:    at Microsoft.Extensions.FileProviders.PhysicalFileProvider..ctor(String root, ExclusionFilters filters)
kavita # [  979.825072] kavita[14893]:    at API.Startup.Configure(IApplicationBuilder app, IBackgroundJobClient backgroundJobs, IWebHostEnvironment env, IHostApplicationLifetime applicationLifetime, IServiceProvider serviceProvider, ICacheService cacheService, IDirectoryService directoryService, IUnitOfWork unitOfWork, IBackupService backupService, IImageService imageService) in /build/source/API/Startup.cs:line 335
kavita # [  979.827836] kavita[14893]:    at System.RuntimeMethodHandle.InvokeMethod(Object target, Void** arguments, Signature sig, Boolean isConstructor)
kavita # [  979.828901] kavita[14893]:    at System.Reflection.MethodBaseInvoker.InvokeWithManyArgs(Object obj, BindingFlags invokeAttr, Binder binder, Object[] parameters, CultureInfo culture)
kavita # [  979.830210] kavita[14893]:    at Microsoft.AspNetCore.Hosting.ConfigureBuilder.Invoke(Object instance, IApplicationBuilder builder)
kavita # [  979.831199] kavita[14893]:    at Microsoft.AspNetCore.Hosting.GenericWebHostService.StartAsync(CancellationToken cancellationToken)
kavita # [  979.833059] kavita[14893]: [Kavita] [2024-03-26 04:37:51.419 +00:00  1] [Error] Microsoft.Extensions.Hosting.Internal.Host Hosting failed to start
kavita # [  979.834193] kavita[14893]: System.ArgumentException: The path must be absolute. (Parameter 'root')
kavita # [  979.834962] kavita[14893]:    at Microsoft.Extensions.FileProviders.PhysicalFileProvider..ctor(String root, ExclusionFilters filters)
kavita # [  979.835978] kavita[14893]:    at API.Startup.Configure(IApplicationBuilder app, IBackgroundJobClient backgroundJobs, IWebHostEnvironment env, IHostApplicationLifetime applicationLifetime, IServiceProvider serviceProvider, ICacheService cacheService, IDirectoryService directoryService, IUnitOfWork unitOfWork, IBackupService backupService, IImageService imageService) in /build/source/API/Startup.cs:line 335
kavita # [  979.838743] kavita[14893]:    at System.RuntimeMethodHandle.InvokeMethod(Object target, Void** arguments, Signature sig, Boolean isConstructor)
kavita # [  979.840124] kavita[14893]:    at System.Reflection.MethodBaseInvoker.InvokeWithManyArgs(Object obj, BindingFlags invokeAttr, Binder binder, Object[] parameters, CultureInfo culture)
kavita # [  979.841437] kavita[14893]:    at Microsoft.AspNetCore.Hosting.ConfigureBuilder.Invoke(Object instance, IApplicationBuilder builder)
kavita # [  979.842431] kavita[14893]:    at Microsoft.AspNetCore.Hosting.GenericWebHostService.StartAsync(CancellationToken cancellationToken)
kavita # [  979.844128] kavita[14893]:    at Microsoft.Extensions.Hosting.Internal.Host.<StartAsync>b__15_1(IHostedService service, CancellationToken token)
kavita # [  979.845243] kavita[14893]:    at Microsoft.Extensions.Hosting.Internal.Host.ForeachService[T](IEnumerable`1 services, CancellationToken token, Boolean concurrent, Boolean abortOnFirstException, List`1 exceptions, Func`3 operation)
kavita # [  979.850599] kavita[14893]: [Kavita] [2024-03-26 04:37:51.444 +00:00  1] [Fatal]  Host terminated unexpectedly
kavita # [  979.851495] kavita[14893]: System.ArgumentException: The path must be absolute. (Parameter 'root')
kavita # [  979.852343] kavita[14893]:    at Microsoft.Extensions.FileProviders.PhysicalFileProvider..ctor(String root, ExclusionFilters filters)
kavita # [  979.854060] kavita[14893]:    at API.Startup.Configure(IApplicationBuilder app, IBackgroundJobClient backgroundJobs, IWebHostEnvironment env, IHostApplicationLifetime applicationLifetime, IServiceProvider serviceProvider, ICacheService cacheService, IDirectoryService directoryService, IUnitOfWork unitOfWork, IBackupService backupService, IImageService imageService) in /build/source/API/Startup.cs:line 335
kavita # [  979.856825] kavita[14893]:    at System.RuntimeMethodHandle.InvokeMethod(Object target, Void** arguments, Signature sig, Boolean isConstructor)
kavita # [  979.857905] kavita[14893]:    at System.Reflection.MethodBaseInvoker.InvokeWithManyArgs(Object obj, BindingFlags invokeAttr, Binder binder, Object[] parameters, CultureInfo culture)
kavita # [  979.859218] kavita[14893]:    at Microsoft.AspNetCore.Hosting.ConfigureBuilder.Invoke(Object instance, IApplicationBuilder builder)
kavita # [  979.860215] kavita[14893]:    at Microsoft.AspNetCore.Hosting.GenericWebHostService.StartAsync(CancellationToken cancellationToken)
kavita # [  979.861214] kavita[14893]:    at Microsoft.Extensions.Hosting.Internal.Host.<StartAsync>b__15_1(IHostedService service, CancellationToken token)
kavita # [  979.862296] kavita[14893]:    at Microsoft.Extensions.Hosting.Internal.Host.ForeachService[T](IEnumerable`1 services, CancellationToken token, Boolean concurrent, Boolean abortOnFirstException, List`1 exceptions, Func`3 operation)
kavita # [  979.863916] kavita[14893]:    at Microsoft.Extensions.Hosting.Internal.Host.StartAsync(CancellationToken cancellationToken)
kavita # [  979.865123] kavita[14893]:    at Microsoft.Extensions.Hosting.HostingAbstractionsHostExtensions.RunAsync(IHost host, CancellationToken token)
kavita # [  979.866184] kavita[14893]:    at Microsoft.Extensions.Hosting.HostingAbstractionsHostExtensions.RunAsync(IHost host, CancellationToken token)
kavita # [  979.867241] kavita[14893]:    at API.Program.Main(String[] args) in /build/source/API/Program.cs:line 116
kavita # [  979.905592] systemd[1]: kavita.service: Deactivated successfully.
kavita # [  979.908392] systemd[1]: kavita.service: Consumed 2.373s CPU time, no IP traffic.
kavita # [  979.911450] systemd[1]: run-credentials-kavita.service.mount: Deactivated successfully.
kavita #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
kavita #                                  Dload  Upload   Total   Spent    Left  Speed
kavita #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
kavita # curl: (7) Failed to connect to kavita port 5000 after 11 ms: Couldn't connect to server
kavita # [  980.162059] systemd[1]: kavita.service: Scheduled restart job, restart counter is at 322.
kavita # [  980.166589] systemd[1]: Starting Kavita...
kavita # [  980.256907] systemd[1]: Started Kavita.
kavita #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
kavita #                                  Dload  Upload   Total   Spent    Left  Speed
kavita #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
kavita # curl: (7) Failed to connect to kavita port 5000 after 22 ms: Couldn't connect to server
kavita #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
kavita #                                  Dload  Upload   Total   Spent    Left  Speed
kavita #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
kavita # curl: (7) Failed to connect to kavita port 5000 after 17 ms: Couldn't connect to server
cleanup
kill machine (pid 9)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/bin/python3.11)
```
